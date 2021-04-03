From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Sat, 03 Apr 2021 03:06:49 +0000
Message-ID: <118377.rc606608090@nixpkgs.nixlore.dev>
In-Reply-To: <118377.patch.3c2a675b05a0@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.patch.3c2a675b05a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r606608090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/methane/default.nix b/pkgs/games/methane/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  installPhase  = ''
> +    mkdir -p $out/bin/
> +    cp methane $out/bin
> +    mkdir -p $out/share/methane/
> +    cp -r resources/* $out/share/methane/.
> +    mkdir -p $out/share/docs
> +    cp -r docs/* $out/share/docs/.

```suggestion
    mkdir -p $out/bin/ $out/share/docs $out/share/methane/
    cp methane $out/bin
    cp -r resources/* $out/share/methane/.
    cp -r docs/* $out/share/docs/.
```
