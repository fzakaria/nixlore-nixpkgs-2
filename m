From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Mon, 30 Oct 2023 16:11:05 +0000
Message-ID: <157161.rc1376479463@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc1369010401@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc1369010401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r1376479463
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -41,4 +42,8 @@ python3Packages.buildPythonApplication {
>      echo -e "\x1b[32m## run black\x1b[0m"
>      black --check --diff .
>    '';
> +
> +  passthru.tests = {
> +    inherit (nixosTests.nixos-test-driver) driver;

Done.
