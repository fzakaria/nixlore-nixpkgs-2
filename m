From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: init at 0.2.5
Date: Sun, 23 Jul 2023 16:52:00 +0000
Message-ID: <244632.rc1271480084@nixpkgs.nixlore.dev>
In-Reply-To: <244632.patch.fc8f6d7fdd4d@nixpkgs.nixlore.dev>
References: <244632@nixpkgs.nixlore.dev> <244632.patch.fc8f6d7fdd4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244632#discussion_r1271480084
X-GitHub-Login: SuperSandro2000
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

```suggestion
    python311
```
which features do you need from python3Full?
