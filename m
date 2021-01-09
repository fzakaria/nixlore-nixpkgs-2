From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/boot: Specify the type for tmpfs mounts
Date: Sat, 09 Jan 2021 15:44:19 +0000
Message-ID: <108860.rc554440527@nixpkgs.nixlore.dev>
In-Reply-To: <108860.rc554438668@nixpkgs.nixlore.dev>
References: <108860@nixpkgs.nixlore.dev> <108860.rc554438668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108860#discussion_r554440527
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -34,6 +34,7 @@ with lib;
>        {
>          what = "tmpfs";
>          where = "/tmp";
> +        type = "tmpfs";
>          mountConfig.Options = [ "mode=1777" "strictatime" "rw" "nosuid" "nodev" "size=50%" ];

Yeah I saw that after I posted the PR and forgot to update 😅, although that has been there since May, so probably isn't something that is worth us forking it for IMO (As most people will never run into it)
