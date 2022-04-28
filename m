From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: init at 1.6.4
Date: Thu, 28 Apr 2022 09:42:07 +0000
Message-ID: <167727.rc860691751@nixpkgs.nixlore.dev>
In-Reply-To: <167727.patch.4c5591606cf0@nixpkgs.nixlore.dev>
References: <167727@nixpkgs.nixlore.dev> <167727.patch.4c5591606cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167727#discussion_r860691751
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/sparrow/openimajgrabber.nix b/pkgs/applications/blockchains/sparrow/openimajgrabber.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A collection of libraries and tools for multimedia (images, text, video, audio, etc.) content analysis and content generation. This package only builds the OpenIMAJGrabber for Linux.";
> +    homepage = "http://www.openimaj.org";
> +    license = licenses.bsd0;
> +    maintainers = with maintainers; [ emmanuelrosa _1000101 ];
> +    platforms = [ "x86_64-linux" ];

Since we are building from source we can use `platforms = platforms.linux;`
