From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Sun, 31 May 2020 23:55:03 +0000
Message-ID: <89171.rc432997473@nixpkgs.nixlore.dev>
In-Reply-To: <89171.rc432972196@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev> <89171.rc432972196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#discussion_r432997473
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11065,6 +11065,8 @@ in
>  
>    uhd = callPackage ../applications/radio/uhd { };
>  
> +  uhhyou.lv2 = callPackage ../applications/audio/uhhyou.lv2 { };

I agree a category for lv2 plugins might be useful.
To name this package LV2Plugins, even though tha is the name of the upstream repo, would be verry odd. It would be a good name for the category, not for one small set of plugins.
