From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazel 3 add fish completions
Date: Fri, 17 Jul 2020 12:42:24 +0000
Message-ID: <93062.rc456417176@nixpkgs.nixlore.dev>
In-Reply-To: <93062.rc455020009@nixpkgs.nixlore.dev>
References: <93062@nixpkgs.nixlore.dev> <93062.rc455020009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93062#discussion_r456417176
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -507,9 +507,15 @@ stdenv.mkDerivation rec {
> [...]
> +      ./bazel_src/output/bazel-complete.bash \
> +      $out/share/bash-completion/completions/bazel/bazel-complete.bash
> +    install -Dm644 \
> +      ./bazel_src/scripts/zsh_completion/_bazel \
> +      $out/share/zsh/site-functions/_bazel
> +    install -Dm644 \
> +      ./bazel_src/scripts/fish/completions/bazel.fish \
> +      $out/share/fish/vendor_completions.d/bazel.fish

Great! I always forget that this exists.
