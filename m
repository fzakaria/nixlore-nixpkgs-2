From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Sun, 10 Sep 2023 10:32:39 +0000
Message-ID: <244062.rc1320742410@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320742410
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +  version = "git";
> +  enableParallelBuilding = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ferrandi";
> +    repo = "PandA-bambu";
> +    rev = "1d24ce0f8fe86686dc2366062a8d9707b685b3e6";
> +    sha256 = "sha256-yIe2sRxbfVNvK39Y9zPLKaHwnxiI58jhJkVN/j96Q0A=";

```suggestion
    hash = "sha256-yIe2sRxbfVNvK39Y9zPLKaHwnxiI58jhJkVN/j96Q0A=";
```
