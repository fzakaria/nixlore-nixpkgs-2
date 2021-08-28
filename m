From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes-rs: init at 1.4.4
Date: Sat, 28 Aug 2021 22:54:27 +0000
Message-ID: <135615.rc697927584@nixpkgs.nixlore.dev>
In-Reply-To: <135615.patch.7a750b53e538@nixpkgs.nixlore.dev>
References: <135615@nixpkgs.nixlore.dev> <135615.patch.7a750b53e538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135615#discussion_r697927584
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21946,6 +21946,7 @@ with pkgs;
>    perf-tools = callPackage ../os-specific/linux/perf-tools { };
>  
>    pipes = callPackage ../misc/screensavers/pipes { };
> +  pipes-rs = callPackage ../misc/screensavers/pipes-rs { };

It seems, that different packages are separated by a newline in `pkgs/top-level/all-packages.nix`.
