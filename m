From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hwi: 1.2.1 -> 2.0.0
Date: Wed, 17 Mar 2021 19:33:42 +0000
Message-ID: <116598.rc596324372@nixpkgs.nixlore.dev>
In-Reply-To: <116598.patch.d80b3b0f6429@nixpkgs.nixlore.dev>
References: <116598@nixpkgs.nixlore.dev> <116598.patch.d80b3b0f6429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116598#discussion_r596324372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hwi/default.nix b/pkgs/development/python-modules/hwi/default.nix
> @@ -7,35 +7,28 @@
> [...]
>    propagatedBuildInputs = [
>      bitbox02
>      ecdsa
>      hidapi
>      libusb1
>      mnemonic
>      pyaes
> +    typing-extensions

This package shouldn't be required in 3.7.
