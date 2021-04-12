From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Mon, 12 Apr 2021 02:05:14 +0000
Message-ID: <118377.rc611287041@nixpkgs.nixlore.dev>
In-Reply-To: <118377.patch.55dc257d9f36@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.patch.55dc257d9f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r611287041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clanlib/default.nix b/pkgs/development/libraries/clanlib/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-SVsLWcTP+PCIGDWLkadMpJPj4coLK9dJrW4sc2+HotE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoreconfHook
> +    libtool

```suggestion
    autoreconfHook
```

libtool is included in autoreconfHook.
