From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nullmailer: allow users in the nullmailer group to send mails
Date: Thu, 13 Jul 2023 18:54:31 +0000
Message-ID: <243289.r1529066773@nixpkgs.nixlore.dev>
In-Reply-To: <243289@nixpkgs.nixlore.dev>
References: <243289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243289#pullrequestreview-1529066773
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I tested it and don't observe any problems.

However, I don't understand why exactly is it needed. #231673 doesn't seem to directly require this change. Do you mean that hardened services can share the group with nullmailer and thus talk to it?

Reviewed-by: wentasah <wentasah@users.noreply.github.com>
