From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolframscript: init at 12.1.0
Date: Sun, 29 Nov 2020 04:23:23 +0000
Message-ID: <93579.rc532153146@nixpkgs.nixlore.dev>
In-Reply-To: <93579.patch.561a12e64f83@nixpkgs.nixlore.dev>
References: <93579@nixpkgs.nixlore.dev> <93579.patch.561a12e64f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93579#discussion_r532153146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolframscript/default.nix b/pkgs/applications/science/math/wolframscript/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      https://account.wolfram.com/products/downloads/wolframscript
> +      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
> +    '';
> +    sha256 = "397b67fd1879c6009d23b40c55a43ff104a7253abb87de221faeeb374765aca1";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook # Automatically setup the loader, and do the magic

```suggestion
    autoPatchelfHook
```
