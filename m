From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make SECURITY_LOCKDOWN_LSM optional
Date: Mon, 11 Jan 2021 08:48:02 +0000
Message-ID: <109000.rc554893632@nixpkgs.nixlore.dev>
In-Reply-To: <109000.rc554782922@nixpkgs.nixlore.dev>
References: <109000@nixpkgs.nixlore.dev> <109000.rc554782922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109000#discussion_r554893632
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -424,7 +424,7 @@ let
>        MODULE_SIG            = no; # r13y, generates a random key during build and bakes it in
>        # Depends on MODULE_SIG and only really helps when you sign your modules
>        # and enforce signatures which we don't do by default.
> -      SECURITY_LOCKDOWN_LSM = no;
> +      SECURITY_LOCKDOWN_LSM = option no;

Ok, thanks :)
