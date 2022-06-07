From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: use SRI hash format
Date: Tue, 07 Jun 2022 00:53:42 +0000
Message-ID: <176493.rc890674831@nixpkgs.nixlore.dev>
In-Reply-To: <176493.patch.251daa8b0d92@nixpkgs.nixlore.dev>
References: <176493@nixpkgs.nixlore.dev> <176493.patch.251daa8b0d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176493#discussion_r890674831
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -10,27 +19,27 @@
> [...]
> -  pname = "coreutils${optionalString (!minimal) "-full"}";
> +  pname = "coreutils${lib.optionalString (!minimal) "-full"}";
>    version = "9.1";
>  
>    src = fetchurl {
>      url = "mirror://gnu/coreutils/coreutils-${version}.tar.xz";
> -    sha256 = "sha256:08q4b0w7mwfxbqjs712l6wrwl2ijs7k50kssgbryg9wbsw8g98b1";
> +    sha256 = "sha256-YaH0ENeLp+fzelpPUObRMgrKMzdUhKMlXt3xejhYBCM=";

```suggestion
    hash = "sha256-YaH0ENeLp+fzelpPUObRMgrKMzdUhKMlXt3xejhYBCM=";
```
