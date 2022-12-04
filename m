From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Sun, 04 Dec 2022 11:03:49 +0000
Message-ID: <203449.rc1038950176@nixpkgs.nixlore.dev>
In-Reply-To: <203449.patch.4e937f0d6b8f@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.patch.4e937f0d6b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1038950176
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  makeFlags = [
> +    "-C src/Linux"
> +  ];
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +  ];

```suggestion
```
