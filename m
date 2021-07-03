From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base.nix: Add 'live.nixos.passwd' boot option
Date: Sat, 03 Jul 2021 08:06:27 +0000
Message-ID: <107626.rc663334719@nixpkgs.nixlore.dev>
In-Reply-To: <107626.rc663333773@nixpkgs.nixlore.dev>
References: <107626@nixpkgs.nixlore.dev> <107626.rc663333773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107626#discussion_r663334719
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/boot-problems.section.md b/nixos/doc/manual/administration/boot-problems.section.md
> @@ -30,6 +30,12 @@ If NixOS fails to boot, there are a number of kernel command line parameters tha
>  
>  : Make systemd very verbose and send log messages to the console instead of the journal. For more parameters recognised by systemd, see systemd(1).
>  
> +In addition, these arguments are recognised by the live image only:
> +
> +`live.nixos.passwd=password`
> +
> +: Set the password for the `nixos` live user. This can be used for SSH access if there are issues using the terminal.

But that will prevent it from formatting as a list?
![image](https://user-images.githubusercontent.com/10761079/124347703-3ef2e980-dbe6-11eb-93e3-2e20e0c29622.png)
vs
![image](https://user-images.githubusercontent.com/10761079/124347712-487c5180-dbe6-11eb-82c6-46977a5b07d6.png)
