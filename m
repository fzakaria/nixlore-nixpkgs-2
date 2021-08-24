From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnapper: add meta
Date: Tue, 24 Aug 2021 07:18:51 +0000
Message-ID: <135242.rc694569083@nixpkgs.nixlore.dev>
In-Reply-To: <135242.rc693542949@nixpkgs.nixlore.dev>
References: <135242@nixpkgs.nixlore.dev> <135242.rc693542949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135242#discussion_r694569083
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnapper/default.nix b/pkgs/tools/backup/tarsnapper/default.nix
> @@ -1,25 +1,44 @@
> [...]
> -
> -  patches = [ ./remove-argparse.patch ];
> +  patches = [
> +    # Remove standard module argparse from requirements
> +    ./remove-argparse.patch
> +  ];
>  
>    makeWrapperArgs = ["--prefix PATH : ${tarsnap}/bin"];

Thanks, updated.
