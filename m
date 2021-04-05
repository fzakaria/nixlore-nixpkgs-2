From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Mon, 05 Apr 2021 19:21:25 +0000
Message-ID: <118411.rc607279154@nixpkgs.nixlore.dev>
In-Reply-To: <118411.patch.96fc3c388026@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev> <118411.patch.96fc3c388026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#discussion_r607279154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpufetch/default.nix b/pkgs/tools/misc/cpufetch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev    = "v${version}";
> +    sha256 = "1gncgkhqd8bnz254qa30yyl10qm28dwx6aif0dwrj38z5ql40ck9";
> +  };
> +
> +  installPhase = ''
> +    mkdir "$out"
> +    install -Dm755 "cpufetch"   "$out/usr/bin/cpufetch"
> +    install -Dm644 "LICENSE"    "$out/usr/share/licenses/cpufetch-git/LICENSE"

```suggestion
    install -Dm644 LICENSE    $out/usr/share/cpufetch/LICENSE
```
