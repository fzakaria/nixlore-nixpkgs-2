From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust docs: Compiling a single workspace member
Date: Fri, 30 Jun 2023 15:59:31 +0000
Message-ID: <180322.rc1248039020@nixpkgs.nixlore.dev>
In-Reply-To: <180322.rc1247986676@nixpkgs.nixlore.dev>
References: <180322@nixpkgs.nixlore.dev> <180322.rc1247986676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180322#discussion_r1248039020
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -213,6 +213,36 @@ rustPlatform.buildRustPackage rec {
>  }
>  ```
>  
> +### Cargo Workspaces {#workspaces}

they are global. best to use the most common id prefix of the file, which seems to be the empty string. would suggest something more reminiscent of the section path:
```suggestion
### Cargo Workspaces {#rust-cargo-workspaces}
```

(and at some point we really have to reassign all heading ids because the present situation is not going to lead anywhere good)
