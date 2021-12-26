From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala-lint: unstable-2021-02-17 -> unstable-2021-11-18
Date: Sun, 26 Dec 2021 14:55:08 +0000
Message-ID: <152231.rc775252136@nixpkgs.nixlore.dev>
In-Reply-To: <152231.patch.729053d2e8e8@nixpkgs.nixlore.dev>
References: <152231@nixpkgs.nixlore.dev> <152231.patch.729053d2e8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152231#discussion_r775252136
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vala-lint/default.nix b/pkgs/development/tools/vala-lint/default.nix
> @@ -10,21 +10,22 @@
> [...]
> +    sha256 = "sha256-bQaj2bETzl6ykgrpE2iLAvx691aGDLFteL/ulfoKuEk=";
>    };
>  
>    patches = [
> -    # Fix build against vala-0.54+. Pull fix pending upstream
> +    # Fix build against vala-0.54.3+. Pull fix pending upstream
>      # inclusion: https://github.com/vala-lang/vala-lint/pull/155
>      (fetchpatch {

Just a note that we still need this.
