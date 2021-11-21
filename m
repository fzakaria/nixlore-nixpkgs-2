From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nux: init at 0.1.4
Date: Sun, 21 Nov 2021 09:42:26 +0000
Message-ID: <146820.rc753773572@nixpkgs.nixlore.dev>
In-Reply-To: <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
References: <146820@nixpkgs.nixlore.dev> <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146820#discussion_r753773572
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nux/default.nix b/pkgs/tools/misc/nux/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [ asciidoctor installShellFiles ];
> +  buildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    description = "A wrapper over the nix cli";
> +    homepage = "https://github.com/NuxPackage/nux";
> +    license = with licenses; [ gpl3 ];
> +    maintainers = [ drzoidberg ];

```suggestion
    maintainers = with maintainers; [ drzoidberg ];
```

Hopefully this will make the CI happy!
