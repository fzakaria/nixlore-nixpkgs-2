From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Fri, 16 Sep 2022 09:20:38 +0000
Message-ID: <188890.rc972824482@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r972824482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    # Copy to installation directory
> +    mkdir -pv $out/tmcbeans
> +    cp -a . $out/tmcbeans
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''

```suggestion

```
