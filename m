From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nullmailer: allow users in the nullmailer group to send mails
Date: Thu, 13 Jul 2023 19:44:01 +0000
Message-ID: <243289.c1634811230@nixpkgs.nixlore.dev>
In-Reply-To: <243289@nixpkgs.nixlore.dev>
References: <243289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243289#issuecomment-1634811230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I don't understand why exactly is it needed. #231673 doesn't seem to directly require this change. Do you mean that hardened services can share the group with nullmailer and thus talk to it?

yes but because sendmail is always a setuid binary it can't be executed at all under hardened services.
