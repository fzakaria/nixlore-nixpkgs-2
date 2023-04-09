From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infisical: init at 0.3.7
Date: Sun, 09 Apr 2023 02:08:03 +0000
Message-ID: <225258.rc1161180842@nixpkgs.nixlore.dev>
In-Reply-To: <225258.patch.a89ddac47116@nixpkgs.nixlore.dev>
References: <225258@nixpkgs.nixlore.dev> <225258.patch.a89ddac47116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225258#discussion_r1161180842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    sourceRoot = ".";
> +    installPhase = ''
> +      mkdir -p $out/bin/
> +      mkdir -p $out/share/completions/
> +      mkdir -p $out/share/man/
> +      cp completions/* $out/share/completions/
> +      cp manpages/* $out/share/man/

Why isn't installManPage and installShellCompletion used here, too?
