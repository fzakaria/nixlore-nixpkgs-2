From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.2.0 -> 2.3.0
Date: Sun, 17 Jan 2021 16:13:14 +0000
Message-ID: <107187.rc559202654@nixpkgs.nixlore.dev>
In-Reply-To: <107187.rc559106067@nixpkgs.nixlore.dev>
References: <107187@nixpkgs.nixlore.dev> <107187.rc559106067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107187#discussion_r559202654
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -1,37 +1,44 @@
> [...]
>    pname = "prusa-slicer";
> -  version = "2.2.0";
> +  version = "2.3.0";
>  
>    nativeBuildInputs = [
>      cmake
> +    copyDesktopItems
>      pkgconfig

Done :)
