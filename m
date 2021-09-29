From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-quickfix: init at 0.0.4
Date: Wed, 29 Sep 2021 19:30:16 +0000
Message-ID: <139952.rc718822038@nixpkgs.nixlore.dev>
In-Reply-To: <139952.patch.0b612ad35ab1@nixpkgs.nixlore.dev>
References: <139952@nixpkgs.nixlore.dev> <139952.patch.0b612ad35ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139952#discussion_r718822038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-quickfix/default.nix b/pkgs/applications/version-management/git-and-tools/git-quickfix/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    libiconv
> +  ];
> +
> +  cargoSha256 = "sha256-ENeHPhEBniR9L3J5el6QZrIS1Q4O0pNiSzJqP1aQS9Q=";
> +
> +  meta = with lib; {
> +    description =
> +      "Quickfix allows you to commit changes in your git repository to a new branch without leaving the current branch";

```suggestion
    description = "Quickfix allows you to commit changes in your git repository to a new branch without leaving the current branch";
```
