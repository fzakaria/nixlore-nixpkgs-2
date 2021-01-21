From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concurrentqueue: init at 1.0.2.
Date: Thu, 21 Jan 2021 15:39:45 +0000
Message-ID: <110319.rc561980573@nixpkgs.nixlore.dev>
In-Reply-To: <110319.patch.84fda41a04ff@nixpkgs.nixlore.dev>
References: <110319@nixpkgs.nixlore.dev> <110319.patch.84fda41a04ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110319#discussion_r561980573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concurrentqueue/default.nix b/pkgs/development/libraries/concurrentqueue/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "cameron314";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1wj5i2yvdapbmpjmn0pyk2c9v03194zckxa6n5g9havqlsby78gs";
> +  };
> +
> +  # The makefile uses relative paths so setting makefile or makeFlags doesn't work.
> +  preBuild = "cd build";

```suggestion
  preBuild = ''
    cd build
  '';
```
