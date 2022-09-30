From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-remapper: 1.4.2 -> 1.5.0
Date: Fri, 30 Sep 2022 19:39:08 +0000
Message-ID: <191967.rc984898546@nixpkgs.nixlore.dev>
In-Reply-To: <191967.patch.cb27f2cf3299@nixpkgs.nixlore.dev>
References: <191967@nixpkgs.nixlore.dev> <191967.patch.cb27f2cf3299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191967#discussion_r984898546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -34,9 +34,9 @@
> [...]
>    # The names are prefixed with input_remapper to avoid potential
>    # collisions with package names
> -, input_remapper_version ? "1.4.2"
> -, input_remapper_src_rev ? "af20f87a1298153e765b840a2164ba63b9ef937a"
> -, input_remapper_src_hash ? "sha256-eG4Fx1z74Bq1HrfmzOuULQLziGdWnHLax8y2dymjWsI="
> +, input_remapper_version ? "1.5.0"
> +, input_remapper_src_rev ? "e31a1b2bc5d23fe13130afcc242063196335399f"
> +, input_remapper_src_hash ? "sha256-KPQLgXSonuOgphagYN2JN+CMIpmjTIPUTCqOPDk0UYU="

Please inline this. overrideAttrs can always be used to change those.
