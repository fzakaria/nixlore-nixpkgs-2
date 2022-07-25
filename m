From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlaunch: init at 1.3.13
Date: Mon, 25 Jul 2022 00:33:47 +0000
Message-ID: <139411.rc928336093@nixpkgs.nixlore.dev>
In-Reply-To: <139411.rc928230895@nixpkgs.nixlore.dev>
References: <139411@nixpkgs.nixlore.dev> <139411.rc928230895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139411#discussion_r928336093
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2824,6 +2824,16 @@
> [...]
>    };
> +  danc86 = {
> +    name = "Dan Callaghan";
> +    email = "djc@djc.id.au";
> +    github = "danc86";
> +    githubId = 398575;
> +    keys = [{
> +      longkeyid = "rsa4096/0x26B5AA2FDAF2F30A";

Ah, right, seems `longkeyid` has been removed on `master` since I originally wrote this commit. I've amended it to drop `longkeyid`.
