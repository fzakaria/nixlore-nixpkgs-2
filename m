From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: init at unstable-2023-04-07
Date: Tue, 28 Mar 2023 00:39:17 +0000
Message-ID: <210667.rc1149912424@nixpkgs.nixlore.dev>
In-Reply-To: <210667.patch.d0242fd7fe1a@nixpkgs.nixlore.dev>
References: <210667@nixpkgs.nixlore.dev> <210667.patch.d0242fd7fe1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210667#discussion_r1149912424
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/discordo/default.nix b/pkgs/applications/networking/discordo/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "ayn2op";
> +    repo = pname;
> +    rev = "b6524689788345cf265d584cd37cee734d220d61";
> +    hash = "sha256-Y3O41r6pxRcePOhszgDjXI4tCtArgD9sTkxTZwIWtMA=";
> +  };
> +
> +  vendorHash = "sha256-2xTGdwfQlHgprrJ1xEBSnlDHTwNMjGnhEKN1hgVg5So=";
> +

```suggestion

  ldflags = [ "-w" "-s" ];
  
```
