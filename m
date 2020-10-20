From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: order after nss-lookup.target
Date: Tue, 20 Oct 2020 19:16:21 +0000
Message-ID: <99901.c713081998@nixpkgs.nixlore.dev>
In-Reply-To: <99901@nixpkgs.nixlore.dev>
References: <99901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99901#issuecomment-713081998
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I saw them as well. This might be related to the DNS servers being "ready" before they actually are?

This is likely not a complete fix for it but still IMHO a change that is worth carrying as the order is explicitly stated.
