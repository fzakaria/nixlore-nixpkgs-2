From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 19:33:59 +0000
Message-ID: <155290.rc786255429@nixpkgs.nixlore.dev>
In-Reply-To: <155290.rc785824721@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.rc785824721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r786255429
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +, fetchFromGitHub
> +, buildPythonApplication
> +, procps
> +, writeShellScriptBin
> +, findutils
> +, input_remapper_version ? "1.3.0"
> +, input_remapper_src_rev ? "76c3cadcfaa3f244d62bd911aa6642a86233ffa0"
> +, input_remapper_src_hash ? "sha256-llSgPwCLY34sAmDEuF/w2qeXdPFLLo1MIPBmbxwZZ3k="

https://github.com/LunNova/nixos-configs/commit/aa44169b8a06a98e2854f559a9784ea82642d8c7 - earlier version in our local config which ran into the issue with leaveDotGit for reference
