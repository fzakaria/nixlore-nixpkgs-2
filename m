From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Sat, 16 Oct 2021 17:49:19 +0000
Message-ID: <140994.rc730292725@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.f53133d64c22@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.f53133d64c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r730292725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfacct/default.nix b/pkgs/os-specific/linux/nfacct/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libnetfilter_acct libmnl ];
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/${pname} help > /dev/null

```suggestion
    $out/bin/nfacct help > /dev/null
```
