From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Switch to ManagerEnvironment=
Date: Wed, 30 Mar 2022 21:02:40 +0000
Message-ID: <165453.rc838961750@nixpkgs.nixlore.dev>
In-Reply-To: <165453.rc836299385@nixpkgs.nixlore.dev>
References: <165453@nixpkgs.nixlore.dev> <165453.rc836299385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165453#discussion_r838961750
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -167,10 +167,6 @@ exec 1>&$logOutFd 2>&$logErrFd
>  exec {logOutFd}>&- {logErrFd}>&-
>  
>  
> -# Start systemd.
> +# Start systemd in a clean environment.
>  echo "starting systemd..."
> -
> -PATH=/run/current-system/systemd/lib/systemd:@fsPackagesPath@ \

https://github.com/NixOS/nixpkgs/pull/165453/files#diff-5ea4693beb4bdd8f7efcdd3204ceea67c86f59b3d1c28cde063ddf03e1d20fbfR559 is fine :+1:
