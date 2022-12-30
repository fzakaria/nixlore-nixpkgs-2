From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add --specialisation to nixos-rebuild
Date: Fri, 30 Dec 2022 13:33:03 +0000
Message-ID: <207466.rc1059393153@nixpkgs.nixlore.dev>
In-Reply-To: <207466.patch.2c55eba8f460@nixpkgs.nixlore.dev>
References: <207466@nixpkgs.nixlore.dev> <207466.patch.2c55eba8f460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207466#discussion_r1059393153
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -419,7 +419,6 @@ in {
>    netdata = handleTest ./netdata.nix {};
>    networking.networkd = handleTest ./networking.nix { networkd = true; };
>    networking.scripted = handleTest ./networking.nix { networkd = false; };
> -  specialisation = handleTest ./specialisation.nix {};

Does the new test test everything the old test tested?
