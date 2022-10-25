From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Tue, 25 Oct 2022 13:29:10 +0000
Message-ID: <197639.rc1004490968@nixpkgs.nixlore.dev>
In-Reply-To: <197639.patch.996098b65328@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev> <197639.patch.996098b65328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#discussion_r1004490968
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28257,7 +28257,7 @@ with pkgs;
>        python = python3;
>      };
>    };
> -  gnuradio3_9Packages = lib.recurseIntoAttrs gnuradio.pkgs;
> +  gnuradio3_9Packages = lib.recurseIntoAttrs gnuradio3_9.pkgs;

Thanks for that!
