From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust docs: Compiling a single workspace member
Date: Fri, 30 Jun 2023 15:17:22 +0000
Message-ID: <180322.rc1247986676@nixpkgs.nixlore.dev>
In-Reply-To: <180322.patch.aaca0aa11ede@nixpkgs.nixlore.dev>
References: <180322@nixpkgs.nixlore.dev> <180322.patch.aaca0aa11ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180322#discussion_r1247986676
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -213,6 +213,36 @@ rustPlatform.buildRustPackage rec {
>  }
>  ```
>  
> +### Cargo Workspaces {#workspaces}


```suggestion
### Cargo Workspaces {#cargo-workspaces}
```


Almost sure the anchors are global. @pennae?
