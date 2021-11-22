From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-better-npm-completion: init at unstable-2019-11-19
Date: Mon, 22 Nov 2021 15:34:12 +0000
Message-ID: <144611.rc754392516@nixpkgs.nixlore.dev>
In-Reply-To: <144611.patch.0235225a3c1a@nixpkgs.nixlore.dev>
References: <144611@nixpkgs.nixlore.dev> <144611.patch.0235225a3c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144611#discussion_r754392516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-better-npm-completion/default.nix b/pkgs/shells/zsh/zsh-better-npm-completion/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "0a7cf042415324ec38a186fdcbc9af163f0d7e69";
> +    sha256 = "sha256:16z7k5n1rcl9i61lrm7i5dsqsmhvdp1y4y5ii6hv2xpp470addgy";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/zsh-better-npm-completion
> +
> +    install -m 0644 zsh-better-npm-completion.plugin.zsh $out/share/zsh-better-npm-completion

```suggestion
    install -Dm 0644 zsh-better-npm-completion.plugin.zsh $out/share/zsh-better-npm-completion
```
