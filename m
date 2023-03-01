From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 00:21:41 +0000
Message-ID: <217728.rc1120963827@nixpkgs.nixlore.dev>
In-Reply-To: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1120963827
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,93 @@
> [...]
>    pname = "plymouth";
> -  version = "unstable-2021-10-18";
> -
> -  outputs = [
> -    "out"
> -    "dev"
> -  ];
> +  version = "unstable-2023-02-22";

```suggestion
  version = "unstable-2023-02-22";

  outputs = [ "out" "dev" ];
```

Outputs were removed even though dev output splitting still seems to work fine. It's probably best to leave them in so we don't end up with headers and pkg-config files and such in the primary output
