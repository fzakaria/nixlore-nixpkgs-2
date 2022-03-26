From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Switch to ManagerEnvironment=
Date: Sat, 26 Mar 2022 22:37:37 +0000
Message-ID: <165453.rc835820257@nixpkgs.nixlore.dev>
In-Reply-To: <165453.rc835790378@nixpkgs.nixlore.dev>
References: <165453@nixpkgs.nixlore.dev> <165453.rc835790378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165453#discussion_r835820257
X-GitHub-Login: ajs124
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

probably, yes
