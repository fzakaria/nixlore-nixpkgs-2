From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Fri, 16 Feb 2024 08:02:34 +0000
Message-ID: <258684.rc1492088658@nixpkgs.nixlore.dev>
In-Reply-To: <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1492088658
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -1,17 +1,24 @@
> [...]
> +
>    pname = "auto-cpufreq";
> -  version = "1.9.9";
> +  version = "2.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "AdnanHodzic";
>      repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
