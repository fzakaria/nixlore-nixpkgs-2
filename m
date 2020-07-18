From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc4: 1.6 -> 1.8
Date: Sat, 18 Jul 2020 09:17:32 +0000
Message-ID: <93375.rc456770017@nixpkgs.nixlore.dev>
In-Reply-To: <93375.patch.424936ed33a8@nixpkgs.nixlore.dev>
References: <93375@nixpkgs.nixlore.dev> <93375.patch.424936ed33a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93375#discussion_r456770017
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cvc4/default.nix b/pkgs/applications/science/logic/cvc4/default.nix
> @@ -1,19 +1,20 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://cvc4.cs.stanford.edu/downloads/builds/src/cvc4-${version}.tar.gz";
> -    sha256 = "1iw793zsi48q91lxpf8xl8lnvv0jsj4whdad79rakywkm1gbs62w";
> +  src = fetchFromGitHub {
> +    owner  = "cvc4";
> +    repo   = "cvc4";
> +    rev    = "${version}";

```suggestion
    rev    = version;
```
