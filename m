From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Tue, 29 Nov 2022 19:18:04 +0000
Message-ID: <198269.rc1035184510@nixpkgs.nixlore.dev>
In-Reply-To: <198269.rc1034787071@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev> <198269.rc1034787071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#discussion_r1035184510
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-twirp_typescript/default.nix b/pkgs/development/tools/protoc-gen-twirp_typescript/default.nix
> @@ -1,24 +1,24 @@
>  { lib, buildGoModule, fetchFromGitHub }:
>  
> -buildGoModule {
> +buildGoModule rec {
>    pname = "protoc-gen-twirp_typescript";
> -  version = "unstable-2021-03-29";
> +  version = "535986b31881a214db3c04f122bcc96a2823a155"; # last released version before archive by repo owner

and done, thanks for the naming link
