From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: init at 0.2.5
Date: Mon, 24 Jul 2023 19:07:52 +0000
Message-ID: <244632.rc1272646365@nixpkgs.nixlore.dev>
In-Reply-To: <244632.rc1271480084@nixpkgs.nixlore.dev>
References: <244632@nixpkgs.nixlore.dev> <244632.rc1271480084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244632#discussion_r1272646365
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mission-center/default.nix b/pkgs/applications/misc/mission-center/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  nativeBuildInputs = [
> +    blueprint-compiler
> +    cargo
> +    libxml2
> +    meson
> +    ninja
> +    pkg-config
> +    python311Full

It seems that it works fine with `python311` so I have put that.
