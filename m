From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] driftctl: 0.17.0 -> 0.18.0 and clean up the expression
Date: Tue, 14 Dec 2021 21:37:32 +0000
Message-ID: <147896.rc769064821@nixpkgs.nixlore.dev>
In-Reply-To: <147896.patch.a6e6e4545822@nixpkgs.nixlore.dev>
References: <147896@nixpkgs.nixlore.dev> <147896.patch.a6e6e4545822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147896#discussion_r769064821
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "driftctl";
> -  version = "0.17";
> +  version = "0.17.0";
>  
>    src = fetchFromGitHub {
>      owner = "cloudskiff";

s/cloudskiff/snyk
