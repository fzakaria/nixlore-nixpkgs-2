From: "jakobneufeld" <jakobneufeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-shell-color-scripts: init at unstable-2022-02-22
Date: Fri, 10 Jun 2022 14:04:10 +0000
Message-ID: <176756.rc894570094@nixpkgs.nixlore.dev>
In-Reply-To: <176756.rc894405334@nixpkgs.nixlore.dev>
References: <176756@nixpkgs.nixlore.dev> <176756.rc894405334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176756#discussion_r894570094
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dt-shell-color-scripts/default.nix b/pkgs/tools/misc/dt-shell-color-scripts/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, fetchFromGitLab
> +, runtimeShell
> +, bash
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation {
> +    pname = "dt-shell-color-scripts";

yeah sorry. my editor is wierd. I will fix it. Question, could I download the nixpkgs linting tool so I would not have to bother you that much?
