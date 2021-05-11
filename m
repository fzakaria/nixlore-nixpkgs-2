From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup-toolchain-install-master: init at 1.7.3
Date: Tue, 11 May 2021 09:51:40 +0000
Message-ID: <122558.rc630021065@nixpkgs.nixlore.dev>
In-Reply-To: <122558.patch.d9a4bb19b26c@nixpkgs.nixlore.dev>
References: <122558@nixpkgs.nixlore.dev> <122558.patch.d9a4bb19b26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122558#discussion_r630021065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11585,6 +11585,10 @@ in
>    rustup = callPackage ../development/tools/rust/rustup {
>      inherit (darwin.apple_sdk.frameworks) CoreServices Security;
>    };
> +  rustup-toolchain-install-master =
> +    callPackage ../development/tools/rust/rustup-toolchain-install-master {
> +      inherit (darwin.apple_sdk.frameworks) CoreServices Security;
> +    };

```suggestion
  rustup-toolchain-install-master = callPackage ../development/tools/rust/rustup-toolchain-install-master {
    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
  };
```
