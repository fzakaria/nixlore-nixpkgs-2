From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipper2: init at 1.2.2
Date: Sun, 11 Jun 2023 23:31:15 +0000
Message-ID: <236964.rc1225956821@nixpkgs.nixlore.dev>
In-Reply-To: <236964.patch.4e676ca6e1cb@nixpkgs.nixlore.dev>
References: <236964@nixpkgs.nixlore.dev> <236964.patch.4e676ca6e1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236964#discussion_r1225956821
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clipper2/default.nix b/pkgs/development/libraries/clipper2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner  = "AngusJohnson";
> +    repo   = "${pname}";
> +    rev    = "${pname}_${version}";
> +    sha256 = "sha256-u/4GG1A2PAlk8VEWgJX8+EnZ5hpGhu1QbvHwct58sF4=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "AngusJohnson";
    repo = "Clipper2";
    rev = "Clipper2_${version}";
    hash = "sha256-u/4GG1A2PAlk8VEWgJX8+EnZ5hpGhu1QbvHwct58sF4=";
  };
```
