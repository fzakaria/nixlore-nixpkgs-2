From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-04-05 -> 2021-04-12
Date: Mon, 12 Apr 2021 13:31:09 +0000
Message-ID: <119211.rc611630598@nixpkgs.nixlore.dev>
In-Reply-To: <119211.patch.62b44d8dfaf6@nixpkgs.nixlore.dev>
References: <119211@nixpkgs.nixlore.dev> <119211.patch.62b44d8dfaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119211#discussion_r611630598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -5,19 +5,19 @@
> [...]
>    version = "unstable-${rev}";
> -  cargoSha256 = "sha256-kDwdKa08E0h24lOOa7ALeNqHlMjMry/ru1qwCIyKmuE=";
> +  cargoSha256 = "1kzpymapkyzlmwy1lwyk3lnpg7y565j1m11z4xc8m4qyh1rdh8vb";
>  
>    src = fetchFromGitHub {
>      owner = "rust-analyzer";
>      repo = "rust-analyzer";
>      inherit rev;

```suggestion
    rev = version;
```
