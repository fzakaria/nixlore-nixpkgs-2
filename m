From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Sat, 02 Jul 2022 06:15:23 +0000
Message-ID: <179732.rc912326486@nixpkgs.nixlore.dev>
In-Reply-To: <179732.rc912326426@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.rc912326426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r912326486
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    url = "https://fontlibrary.org/assets/downloads/u001/3ea00b3c0c8fa6ce4373e5766fafd651/u001.zip";
> +    sha256 = "sha256-7H32pfr0g68XP5B48VUY99e6fbd7rhH6fEnCKNXWEkU=";
> +    stripRoot = false;
> +  };
> +
> +  dontBuild = true;
> +
> +  # We’ll adjust the nonstandard naming convention here

Better to move the comment near to the code it refers
