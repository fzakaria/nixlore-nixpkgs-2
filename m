From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: support extra registries
Date: Thu, 16 Mar 2023 21:56:00 +0000
Message-ID: <221381.rc1139396411@nixpkgs.nixlore.dev>
In-Reply-To: <221381.patch.48dc4386a44c@nixpkgs.nixlore.dev>
References: <221381@nixpkgs.nixlore.dev> <221381.patch.48dc4386a44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221381#discussion_r1139396411
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -10,6 +10,10 @@
>    # Allow `builtins.fetchGit` to be used to not require hashes for git dependencies
>  , allowBuiltinFetchGit ? false
> 
> +  # Additional registries to pull sources from
> +  #   { "https://<API URL>" = "https://<download URL>"; }

```suggestion
  #   { "https://<registry index URL>" = "https://<download URL>"; }
```
