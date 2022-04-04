From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Mon, 04 Apr 2022 14:47:58 +0000
Message-ID: <167113.rc841826302@nixpkgs.nixlore.dev>
In-Reply-To: <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev> <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#discussion_r841826302
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -1,179 +1,23 @@
> [...]
> -    description = "Professional Video Editing, Color, Effects and Audio Post";
> -    homepage = "https://www.blackmagicdesign.com/products/davinciresolve/";
> -    license = licenses.unfree;
> -    maintainers = with maintainers; [ jshcmpbll ];
> -    platforms = platforms.linux;
> +  beta = generic {
> +    version = "17.4.6";
> +    pname = "davinci-resolve";

please use attribute name
```suggestion
    pname = "davinci-resolve-beta";
```
