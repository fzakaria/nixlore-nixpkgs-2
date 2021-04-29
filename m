From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecpdap: init at 0.1.5
Date: Thu, 29 Apr 2021 08:48:09 +0000
Message-ID: <121130.rc622853222@nixpkgs.nixlore.dev>
In-Reply-To: <121130.patch.ba86df95ac97@nixpkgs.nixlore.dev>
References: <121130@nixpkgs.nixlore.dev> <121130.patch.ba86df95ac97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121130#discussion_r622853222
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ecpdap/default.nix b/pkgs/development/tools/ecpdap/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoSha256 = "08xcnvbxm508v03b3hmz71mpa3yd8lamvazxivp6qsv46ri163mn";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libusb1 ];
> +
> +  # doCheck = false;
> +  # cargoBuildFlags = "--offline";

```suggestion

```
