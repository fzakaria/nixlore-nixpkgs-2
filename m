From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 23 Apr 2021 21:19:19 +0000
Message-ID: <120447.rc619501167@nixpkgs.nixlore.dev>
In-Reply-To: <120447.patch.932ec5518e85@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev> <120447.patch.932ec5518e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#discussion_r619501167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-console-scripts/default.nix b/pkgs/development/python-modules/pytest-console-scripts/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    description = "Pytest plugin for testing console scripts";
> +    longDescription = ''
> +      Pytest-console-scripts is a pytest plugin for running python scripts from within tests.
> +      It's quite similar to subprocess.run(), but it also has an in-process mode, where the scripts are executed by the interpreter that's running pytest (using some amount of sandboxing).
> +    '';
> +    homepage = "https://github.com/kvas-it/pytest-console-scripts";
> +    license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
```
