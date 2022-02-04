From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11: add 'latest' alias
Date: Fri, 04 Feb 2022 15:56:29 +0000
Message-ID: <158092.rc799595862@nixpkgs.nixlore.dev>
In-Reply-To: <158092.rc799593458@nixpkgs.nixlore.dev>
References: <158092@nixpkgs.nixlore.dev> <158092.rc799593458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158092#discussion_r799595862
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -14,70 +14,79 @@ let
> [...]
> +      else legacy_390;
>  
> -  beta = generic {
> -    version = "510.39.01";
> -    sha256_64bit = "sha256-Lj7cOvulhApeuRycIiyYy5kcPv3ZlM8qqpPUWl0bmRs=";
> -    settingsSha256 = "sha256-qlSwNq0wC/twvrbQjY+wSTcDaV5KG4Raq6WkzTizyXw=";
> -    persistencedSha256 = "sha256-UNrl/hfiNXKGACQ7aHpsNcfcHPWVnycQ51yaa3eKXhI=";
> -  };

Weird, this is how I see the review comment on the diff:

![image](https://user-images.githubusercontent.com/303897/152560447-fc6ba288-206f-4164-9e82-ab258810bf1d.png)
