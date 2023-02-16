From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Thu, 16 Feb 2023 21:08:11 +0000
Message-ID: <140669.rc1109024565@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc779053163@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc779053163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r1109024565
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,512 @@
> [...]
> +        else:
> +            profile_dir = self.__profile_dir()
> +
> +        eval_code = getenv('NIXOS_NSPAWN_EVAL', '@eval@')
> +        trace_arg = None if not show_trace else "--show-trace"
> +        args = [
> +            "nix-env", "-p", f"{profile_dir}/system", "--arg", "config", nix_expr,
> +            "-f", eval_code, "--set", "--arg", "nixpkgs", "<nixpkgs>"

Nothing yet, but I'll implement something for that %)
