From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Sat, 24 Jul 2021 20:28:58 +0000
Message-ID: <131258.rc676041291@nixpkgs.nixlore.dev>
In-Reply-To: <131258.rc676035704@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.rc676035704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r676041291
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1105,6 +1105,11 @@ in
>  
>    apksigcopier = callPackage ../development/tools/apksigcopier { };
>  
> +  apksigner = import ../development/tools/apksigner {
> +    inherit runCommand makeWrapper jre;

Yes, I should. Thanks!

I'll blame it on lack of sleep :sweat_smile:
