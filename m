From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maddy: init at 0.4.3
Date: Fri, 05 Feb 2021 10:40:40 +0000
Message-ID: <112005.rc570876913@nixpkgs.nixlore.dev>
In-Reply-To: <112005.patch.6be9ca541a80@nixpkgs.nixlore.dev>
References: <112005@nixpkgs.nixlore.dev> <112005.patch.6be9ca541a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112005#discussion_r570876913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/maddy/default.nix b/pkgs/servers/maddy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "1mi607hl4c9y9xxv5lywh9fvpybprlrgqa7617km9rssbgk4x1v7";
> +  };
> +
> +  vendorSha256 = "16laf864789yiakvqs6dy3sgnnp2hcdbyzif492wcijqlir2swv7";
> +
> +  buildFlagsArray = ''
> +    -ldflags=
> +      -X github.com/foxcpp/maddy.Version=${version}

```suggestion
      -s
      -w
      -X github.com/foxcpp/maddy.Version=${version}
```
