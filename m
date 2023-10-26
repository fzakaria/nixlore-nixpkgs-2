From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Thu, 26 Oct 2023 15:51:52 +0000
Message-ID: <251858.rc1373394049@nixpkgs.nixlore.dev>
In-Reply-To: <251858.patch.4f2a79293fdc@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev> <251858.patch.4f2a79293fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#discussion_r1373394049
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +          "tauri-plugin-log-0.1.0" = "sha256-Ei0j7UNzsK45c8fEV8Yw3pyf4oSG5EYgLB4BRfafq6A=";
> +        };
> +      };
> +
> +      # Workaround:
> +      #   The `tauri` dependency features on the `Cargo.toml` file does not match the allowlist defined under `tauri.conf.json`.
> +      #   Please run `tauri dev` or `tauri build` or add the `updater` feature.
> +      patches = [ ./add-tauri-updater-feature.patch ];

Is this issue tracked upstream? Please link to it.
