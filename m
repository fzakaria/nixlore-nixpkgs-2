From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 18:20:21 +0000
Message-ID: <259039.c1747415174@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747415174
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usage of `pkgs.pkgsStatic` is usually frowned upon inside nixpkgs (because it reimports nixpkgs I believe)

We already use pkgsStatic to build busybox-sandbox-shell, which is used by Nix itself, so all NixOS system evaluations already involve pkgsStatic.
