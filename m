From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grex: init at 1.1.0
Date: Tue, 25 Aug 2020 03:55:36 +0000
Message-ID: <95316.rc476133634@nixpkgs.nixlore.dev>
In-Reply-To: <95316.patch.2a737ef26bcb@nixpkgs.nixlore.dev>
References: <95316@nixpkgs.nixlore.dev> <95316.patch.2a737ef26bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95316#discussion_r476133634
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grex/default.nix b/pkgs/tools/misc/grex/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pemistahl";
> +    repo = "grex";
> +    rev = "v${version}";
> +    sha256 = "1viph7ki6f2akc5mpbgycacndmxnv088ybfji2bfdbi5jnpyavvs";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig perl installShellFiles ];

None of these seem to be needed.

```suggestion
```
