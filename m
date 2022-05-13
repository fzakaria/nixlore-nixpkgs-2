From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 13 May 2022 01:40:06 +0000
Message-ID: <172660.rc871933354@nixpkgs.nixlore.dev>
In-Reply-To: <172660.patch.94f5bd2051f5@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.patch.94f5bd2051f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r871933354
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -147,6 +147,11 @@ installPhase() {
>          fi
>      fi
>  
> +    if [ -n "$firmware" ]; then
> +        # Install the GSP firmware

noob question: what is the GSP firmware?
