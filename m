From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylish: init at unstable-2022-12-05
Date: Thu, 29 Dec 2022 14:26:50 +0000
Message-ID: <208224.rc1058982832@nixpkgs.nixlore.dev>
In-Reply-To: <208224.patch.e772351a7267@nixpkgs.nixlore.dev>
References: <208224@nixpkgs.nixlore.dev> <208224.patch.e772351a7267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208224#discussion_r1058982832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stylish/default.nix b/pkgs/applications/misc/stylish/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    homepage = "https://github.com/thevinter/styli.sh";
> +    description = "A shell script to manage wallpapers";
> +    longDescription = ''
> +      Styli.sh is a Bash script that aims to automate the tedious process
> +of finding new wallpapers, downloading and switching them via the configs.
> +Styli.sh can search for specific wallpapers from unsplash or download a random
> +image from the specified subreddits. If you have pywal it also can set
> +automatically your terminal colors.

```suggestion
    longDescription = ''
      Styli.sh is a Bash script that aims to automate the tedious process
      of finding new wallpapers, downloading and switching them via the 
      configs.
      Styli.sh can search for specific wallpapers from unsplash or download
      a random image from the specified subreddits. If you have pywal it also
      can set automatically your terminal colors.
```
