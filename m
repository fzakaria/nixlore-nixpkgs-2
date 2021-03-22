From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.acpi_call: 2020-04-07 -> 1.2.1
Date: Mon, 22 Mar 2021 09:00:32 +0000
Message-ID: <116410.rc598528627@nixpkgs.nixlore.dev>
In-Reply-To: <116410.rc598360881@nixpkgs.nixlore.dev>
References: <116410@nixpkgs.nixlore.dev> <116410.rc598360881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116410#discussion_r598528627
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/acpi-call/default.nix b/pkgs/os-specific/linux/acpi-call/default.nix
> @@ -29,5 +30,6 @@ stdenv.mkDerivation rec {
>      inherit (src.meta) homepage;

Come on, no need to change random stuff in the expression.
