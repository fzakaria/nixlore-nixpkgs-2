From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycdc: init at unstable-2023-01-24
Date: Sun, 12 Feb 2023 04:45:41 +0000
Message-ID: <215913.rc1103734515@nixpkgs.nixlore.dev>
In-Reply-To: <215913.patch.bfe119a0af0b@nixpkgs.nixlore.dev>
References: <215913@nixpkgs.nixlore.dev> <215913.patch.bfe119a0af0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215913#discussion_r1103734515
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pycdc/default.nix b/pkgs/tools/misc/pycdc/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "sha256-4GqtDtUyJ6bFXvdy1LyilW5LGpPzKEIpb+2GzW/ek0g=";
> +  };
> +
> +  nativeBuildInputs = [ cmake python3 ];
> +
> +  meta = with lib; {
> +    description = "C++ python bytecode disassembler and decompiler";
> +    homepage = "https://github.com/zrax/pycdcgpl";

```suggestion
    homepage = "https://github.com/zrax/pycdc";
```
