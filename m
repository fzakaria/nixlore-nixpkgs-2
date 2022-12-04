From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa, raspa-data: init at 2.0.47
Date: Sun, 04 Dec 2022 19:04:27 +0000
Message-ID: <186127.rc1039016037@nixpkgs.nixlore.dev>
In-Reply-To: <186127.patch.4e72d111e925@nixpkgs.nixlore.dev>
References: <186127@nixpkgs.nixlore.dev> <186127.patch.4e72d111e925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186127#discussion_r1039016037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/raspa/default.nix b/pkgs/applications/science/molecular-dynamics/raspa/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    owner = "iRASPA";
> +    repo = "RASPA2";
> +    rev = "v${version}";
> +    hash = "sha256-i8Y+pejiOuyPNJto+/0CmRoAnMljCrnDFx8qDh4I/68=";
> +  };
> +  nativeBuildInputs = [
> +    autoconf
> +    automake

```suggestion
```
included in autoreconfHook
