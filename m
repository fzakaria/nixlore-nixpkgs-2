From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Fri, 15 Jul 2022 00:19:40 +0000
Message-ID: <181261.rc921708475@nixpkgs.nixlore.dev>
In-Reply-To: <181261.patch.dd927c3f52aa@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev> <181261.patch.dd927c3f52aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#discussion_r921708475
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    domain = "gitlab.freedesktop.org";
> +    owner = "realmd";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-Zzt4qgLiJNuSrbtDWuxJEfGL7sWSbqN301q3qXZpn9c=";
> +  };
> +
> +  # https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=01db544de893262e857685e11b33c2a74210181f

Unneeded line - it essentially repeats below at the expression.
Maybe the bugs entry onm gentoo is better

```suggestion
  # https://bugs.gentoo.org/820224
```
