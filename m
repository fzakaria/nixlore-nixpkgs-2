From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for cross compiling to ESP MCUs
Date: Wed, 09 Jun 2021 21:03:15 +0000
Message-ID: <112401.rc648682964@nixpkgs.nixlore.dev>
In-Reply-To: <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
References: <112401@nixpkgs.nixlore.dev> <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401#discussion_r648682964
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -137,6 +137,19 @@ rec {
> [...]
> +    libc = "newlib";
> +  };
> +  esp32 = {
> +    config = "xtensa-esp32-elf";
> +    libc = "newlib";
> +  };
> +  esp32s2 = {
> +    config = "xtensa-esp32s2-elf";

this looks like a very non-standard triple to me? Why not `esp32s2-unknown-none-elf`?
