From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-reattach: init at 1.3
Date: Sat, 12 Nov 2022 21:38:06 +0000
Message-ID: <178894.rc1020809215@nixpkgs.nixlore.dev>
In-Reply-To: <178894.patch.1fb092b81ef3@nixpkgs.nixlore.dev>
References: <178894@nixpkgs.nixlore.dev> <178894.patch.1fb092b81ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178894#discussion_r1020809215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ cmake clang openpam ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fabianishere/pam_reattach";
> +    description =
> +      "Reattach to the user's GUI session on macOS during authentication (for Touch ID support in tmux)";

```suggestion
    description = "Reattach to the user's GUI session on macOS during authentication (for Touch ID support in tmux)";
```
