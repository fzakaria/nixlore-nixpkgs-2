From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenJDK: init 19.0.1
Date: Mon, 07 Nov 2022 02:39:31 +0000
Message-ID: <199802.rc1014958141@nixpkgs.nixlore.dev>
In-Reply-To: <199802.rc1014772459@nixpkgs.nixlore.dev>
References: <199802@nixpkgs.nixlore.dev> <199802.rc1014772459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199802#discussion_r1014958141
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/19.nix b/pkgs/development/compilers/openjdk/openjfx/19.nix
> @@ -0,0 +1,123 @@
> [...]
> +  };
> +
> +in makePackage {
> +  pname = "openjfx-modular-sdk";
> +
> +  gradleProperties = ''
> +    COMPILE_MEDIA = true
> +    COMPILE_WEBKIT = false

I thought now I understand the problem. As a workground, is that possible to use https://github.com/openjdk/jfx/blob/master/WEBKIT-MEDIA-STUBS.md#officially-released-libraries?
