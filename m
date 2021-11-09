From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Tue, 09 Nov 2021 09:32:22 +0000
Message-ID: <143320.rc745435640@nixpkgs.nixlore.dev>
In-Reply-To: <143320.patch.f30d5afabab7@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev> <143320.patch.f30d5afabab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#discussion_r745435640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/tezos/node.nix b/pkgs/applications/blockchains/tezos/node.nix
> @@ -0,0 +1,58 @@
> [...]
> +    tezos-protocol-plugin-010-PtGRANAD
> +    cmdliner
> +    lwt-exit
> +    tls
> +    cstruct
> +  ];
> +
> +  postInstall = "patchShebangs tezos-sandboxed-node.sh";

```suggestion
  postInstall =''
    patchShebangs tezos-sandboxed-node.sh
  '';
```
