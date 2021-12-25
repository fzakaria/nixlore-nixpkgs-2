From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: init at 0.2.0
Date: Sat, 25 Dec 2021 23:09:31 +0000
Message-ID: <152042.rc775177457@nixpkgs.nixlore.dev>
In-Reply-To: <152042.rc775174054@nixpkgs.nixlore.dev>
References: <152042@nixpkgs.nixlore.dev> <152042.rc775174054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152042#discussion_r775177457
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age-plugin-yubikey/default.nix b/pkgs/tools/security/age-plugin-yubikey/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pkg-config
> +, pcsclite
> +, PCSC
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "age-plugin-yubikey";
> +  version = "unstable-2021-12-24";

Unfortunately there is no release or tag `v0.2.0` 😅 
I'll create an issue on their side
