From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pw-volume: init at 0.4.0
Date: Fri, 27 Jan 2023 02:20:11 +0000
Message-ID: <212646.rc1088531285@nixpkgs.nixlore.dev>
In-Reply-To: <212646.patch.79d3cab3adde@nixpkgs.nixlore.dev>
References: <212646@nixpkgs.nixlore.dev> <212646.patch.79d3cab3adde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212646#discussion_r1088531285
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/pw-volume/default.nix b/pkgs/tools/audio/pw-volume/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-u7Ct9Kfwld/h3b6hUZdfHNuDGE4NA3MwrmgUj4g64lw=";
> +  };
> +
> +  cargoPatches = [ (fetchurl {
> +    # update Cargo.lock
> +    url = "https://github.com/smasher164/pw-volume/commit/be104eaaeb84def26b392cc44bb1e7b880bef0fc.patch";
> +    sha256 = "sha256-gssRcKpqxSAvW+2kJzIAR/soIQ3xg6LDZ7OeXds4ulY=";
> +  }) ];

```suggestion
  }) 
];
```
