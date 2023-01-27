From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 27 Jan 2023 12:33:27 +0000
Message-ID: <212795.rc1088911626@nixpkgs.nixlore.dev>
In-Reply-To: <212795@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1088911626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh b/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh
> @@ -0,0 +1,27 @@
> +echo "Sourcing setuptools-rust-hook"
> +
> +setuptoolsRustSetup() {
> +    # This can work only if rustPlatform.cargoSetupHook is also included
> +    if ! command -v cargoSetupPostPatchHook >/dev/null; then
> +        echo "ERROR: setuptools-rust has to be used alongside with rustPlatform.cargoSetupHook."

```suggestion
        echo "ERROR: setuptools-rust has to be used alongside with rustPlatform.cargoSetupHook!"
```
