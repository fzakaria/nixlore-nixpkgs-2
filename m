From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: init at 0.9.2
Date: Fri, 02 Jun 2023 21:37:23 +0000
Message-ID: <234977.rc1214865036@nixpkgs.nixlore.dev>
In-Reply-To: <234977.patch.2bfb44c66d4c@nixpkgs.nixlore.dev>
References: <234977@nixpkgs.nixlore.dev> <234977.patch.2bfb44c66d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234977#discussion_r1214865036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/livebook/default.nix b/pkgs/servers/web-apps/livebook/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-khC3gtRvywgAY6qHslZgAV3kmziJgKhdCB8CDg/HkIU=";
> +  };
> +
> +  mixFodDeps = beamPackages.fetchMixDeps {
> +    pname = "mix-deps-${pname}";
> +    inherit src version;
> +    sha256 = "rwWGs4fGeuyV6BBFgCyyDwKf/YLgs1wY0xnHYy8iioE=";

```suggestion
    hash = "sha256-rwWGs4fGeuyV6BBFgCyyDwKf/YLgs1wY0xnHYy8iioE=";
```
