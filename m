From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Sat, 18 Mar 2023 22:20:07 +0000
Message-ID: <221716.rc1141191350@nixpkgs.nixlore.dev>
In-Reply-To: <221716.rc1141151655@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev> <221716.rc1141151655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#discussion_r1141191350
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -10,6 +10,8 @@
>    # Allow `builtins.fetchGit` to be used to not require hashes for git dependencies
>  , allowBuiltinFetchGit ? false
>  
> +, fetchSubmodules ? false

Ohhh this might be an issue with the convert-to-import-cargo-lock script. I'll look into it
