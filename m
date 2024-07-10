From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trashy: Generate and install man page
Date: Wed, 10 Jul 2024 10:09:43 +0000
Message-ID: <260782.rc1671997191@nixpkgs.nixlore.dev>
In-Reply-To: <260782.patch.5cd96de1e4b3@nixpkgs.nixlore.dev>
References: <260782@nixpkgs.nixlore.dev> <260782.patch.5cd96de1e4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260782#discussion_r1671997191
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trashy/default.nix b/pkgs/tools/misc/trashy/default.nix
> @@ -17,7 +17,10 @@ rustPlatform.buildRustPackage rec {
>      installShellCompletion --cmd trash \

See https://github.com/NixOS/nixpkgs/issues/308283
