From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Sun, 23 Apr 2023 16:55:18 +0000
Message-ID: <215905.rc1174612264@nixpkgs.nixlore.dev>
In-Reply-To: <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1174612264
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,100 @@
> +{ stdenv
> +, rustPlatform
> +, fetchFromGitHub
> +, openssl
> +, symlinkJoin
> +, buildFHSUserEnv

I think ```buildFHSUserEnv``` has been renamed ```buildFHSEnv```.

Also it seems like the FHS env script fails since the latest updates for me: the Firefox window does not open and there is no error. If I use the unwrapped binary, it works!
