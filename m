From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add --specialisation to nixos-rebuild
Date: Fri, 30 Dec 2022 16:02:01 +0000
Message-ID: <207466.rc1059442401@nixpkgs.nixlore.dev>
In-Reply-To: <207466.rc1059393153@nixpkgs.nixlore.dev>
References: <207466@nixpkgs.nixlore.dev> <207466.rc1059393153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207466#discussion_r1059442401
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -419,7 +419,6 @@ in {
>    netdata = handleTest ./netdata.nix {};
>    networking.networkd = handleTest ./networking.nix { networkd = true; };
>    networking.scripted = handleTest ./networking.nix { networkd = false; };
> -  specialisation = handleTest ./specialisation.nix {};

Even more, since the old test had hard-coded paths to specializations (e.g. `/run/current-system/specialisation/inheritconf/bin/switch-to-configuration test`); but in general yeah, we don't lose anything in here.
