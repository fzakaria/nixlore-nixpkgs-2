From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base.nix: Add 'live.nixos.passwd' boot option
Date: Sat, 03 Jul 2021 07:55:51 +0000
Message-ID: <107626.rc663333773@nixpkgs.nixlore.dev>
In-Reply-To: <107626.patch.2e4849b84104@nixpkgs.nixlore.dev>
References: <107626@nixpkgs.nixlore.dev> <107626.patch.2e4849b84104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107626#discussion_r663333773
X-GitHub-Login: Mic92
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

```suggestion
`live.nixos.passwd=password` sets the password for the `nixos` live user. This can be used for SSH access if there are issues using the terminal.
```
