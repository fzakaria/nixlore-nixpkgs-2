From: "rui314" <rui314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mold: 0.9.2 -> 0.9.3, apply patch: "Intercept all invocations of ld, ld.gold or ld.lld"
Date: Wed, 28 Jul 2021 15:44:56 +0000
Message-ID: <131830.rc678429628@nixpkgs.nixlore.dev>
In-Reply-To: <131830.patch.550230b08ee2@nixpkgs.nixlore.dev>
References: <131830@nixpkgs.nixlore.dev> <131830.patch.550230b08ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131830#discussion_r678429628
X-GitHub-Login: rui314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv

mold no longer relies on an external `tbb`. `tbb` is now included as a subdirectory of the project and statically-linked to mold executable.
