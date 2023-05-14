From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Sun, 14 May 2023 07:33:30 +0000
Message-ID: <229867.rc1193091506@nixpkgs.nixlore.dev>
In-Reply-To: <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev> <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#discussion_r1193091506
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
> +
> +  # Some tests fail, but Github Action ensures a proper build
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A task runner and repo management tool for the web ecosystem, written in Rust.";

```suggestion
    description = "A task runner and repo management tool for the web ecosystem, written in Rust";
```
