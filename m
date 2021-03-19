From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: 1.3.0 -> 2.0.0
Date: Fri, 19 Mar 2021 12:34:36 +0000
Message-ID: <116839.rc597642049@nixpkgs.nixlore.dev>
In-Reply-To: <116839.patch.fb1a11c878b0@nixpkgs.nixlore.dev>
References: <116839@nixpkgs.nixlore.dev> <116839.patch.fb1a11c878b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116839#discussion_r597642049
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-valgrind/default.nix b/pkgs/development/tools/rust/cargo-valgrind/default.nix
> @@ -8,18 +8,18 @@
> [...]
> +  version = "2.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "jfrimmel";
>      repo = "cargo-valgrind";
> -    # repo lacks the 1.3.0 tag
> +    # repo lacks the 2.0.0 tag
>      # https://github.com/jfrimmel/cargo-valgrind/issues/33

This issue and comment are no longer needed as the tag has been pushed.
