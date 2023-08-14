From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-fuzz: 0.11.0 -> 0.11.2
Date: Mon, 14 Aug 2023 21:14:52 +0000
Message-ID: <249178.rc1293976930@nixpkgs.nixlore.dev>
In-Reply-To: <249178.patch.cc6ea4f1b226@nixpkgs.nixlore.dev>
References: <249178@nixpkgs.nixlore.dev> <249178.patch.cc6ea4f1b226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249178#discussion_r1293976930
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-fuzz/default.nix b/pkgs/development/tools/rust/cargo-fuzz/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.11.2";
>  
>    src = fetchFromGitHub {
>      owner = "rust-fuzz";
>      repo = "cargo-fuzz";
> -    rev = "v${version}";
> -    sha256 = "sha256-vjKo0L7sYrC7qWdOGSJDWpL04tmNjO3QRwAIRHN/DiI=";
> +    rev = "${version}";

```suggestion
    rev = version;
```
