From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: frontend: replace vendor download with wasm build from source
Date: Thu, 11 May 2023 15:13:58 +0000
Message-ID: <231272.rc1191335501@nixpkgs.nixlore.dev>
In-Reply-To: <231272.patch.a99852ad181f@nixpkgs.nixlore.dev>
References: <231272@nixpkgs.nixlore.dev> <231272.patch.a99852ad181f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231272#discussion_r1191335501
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -1,68 +1,115 @@
> [...]
> +    patches = [(fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/rustwasm/wasm-pack/pull/1257.patch";
> +      sha256 = "sha256-npi9ewh0NaD67crTcje9AYxaLLOJOMzqjqEJXZF2LbQ=";
> +    })];
> +  });
> +
> +  ## replace with upstream wasm rustc, after resolution of
> +  ## https://github.com/NixOS/nixpkgs/issues/89426

```suggestion
  # replace with upstream wasm rustc, after resolution of
  # https://github.com/NixOS/nixpkgs/issues/89426
```
