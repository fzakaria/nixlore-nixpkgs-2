From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjpeg_1: drop
Date: Mon, 25 Jan 2021 10:02:49 +0000
Message-ID: <110706.rc563597142@nixpkgs.nixlore.dev>
In-Reply-To: <110706.rc563565750@nixpkgs.nixlore.dev>
References: <110706@nixpkgs.nixlore.dev> <110706.rc563565750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110706#discussion_r563597142
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -402,6 +402,7 @@ mapAliases ({
>    opencl-icd = ocl-icd; # added 2017-01-20
>    openexr_ctl = ctl; # added 2018-04-25
>    openjpeg_1 = throw "openjpeg_1 has been removed, use openjpeg_2 instead"; # added 2021-01-24
> +  openjpeg_2 = openjpeg; # added 2021-01-25
>    openjpeg_2_1 = openjpeg_2; # added 2018-10-25

Oh wait, that was the one you pointed out. Nevermind :)
