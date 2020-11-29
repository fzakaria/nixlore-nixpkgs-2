From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolframscript: init at 12.1.0
Date: Sun, 29 Nov 2020 04:24:16 +0000
Message-ID: <93579.rc532153203@nixpkgs.nixlore.dev>
In-Reply-To: <93579.patch.561a12e64f83@nixpkgs.nixlore.dev>
References: <93579@nixpkgs.nixlore.dev> <93579.patch.561a12e64f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93579#discussion_r532153203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolframscript/default.nix b/pkgs/applications/science/math/wolframscript/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glibc
> +    gcc-unwrapped
> +  ];
> +
> +  unpackPhase = "true";

```suggestion
  dontUnpack = true;
```
