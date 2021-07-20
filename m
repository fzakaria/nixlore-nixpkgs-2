From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Tue, 20 Jul 2021 22:04:48 +0000
Message-ID: <130847.rc673524432@nixpkgs.nixlore.dev>
In-Reply-To: <130847.patch.b32f827d2437@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev> <130847.patch.b32f827d2437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r673524432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -27,13 +40,23 @@ buildPythonApplication rec {
> [...]
>      hid
>      hjson
>      jsonschema
>      milc
>      pygments
> +    pyrsistent
>      pyusb
> +  ] ++ [ # Binaries need to be in the path so this is in propagatedBuildInputs

Please wrap instead.
