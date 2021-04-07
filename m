From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Wed, 07 Apr 2021 08:08:04 +0000
Message-ID: <118411.rc608433079@nixpkgs.nixlore.dev>
In-Reply-To: <118411.patch.96fc3c388026@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev> <118411.patch.96fc3c388026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#discussion_r608433079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpufetch/default.nix b/pkgs/tools/misc/cpufetch/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  installPhase = ''
> +    mkdir $out
> +    install -Dm755 cpufetch   $out/usr/bin/cpufetch
> +    install -Dm644 LICENSE    $out/usr/share/licenses/cpufetch-git/LICENSE

```suggestion
    install -Dm644 LICENSE    $out/share/licenses/cpufetch/LICENSE
```
