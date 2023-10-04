From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 18:15:15 +0000
Message-ID: <259039.r1658225774@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#pullrequestreview-1658225774
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Usage of `pkgs.pkgsStatic` is usually frowned upon inside nixpkgs (because it reimports nixpkgs I believe), but this provides us with a way to counteract the vulnerability quickly and maybe perfect this idea on the long run.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
