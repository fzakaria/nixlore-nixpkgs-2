From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Mon, 08 Mar 2021 18:15:10 +0000
Message-ID: <115422.rc589642210@nixpkgs.nixlore.dev>
In-Reply-To: <115422.rc589539670@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev> <115422.rc589539670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r589642210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shticker_book_unwritten/default.nix b/pkgs/games/shticker_book_unwritten/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "shticker_book_unwritten";
> +  version = "1.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "JonathanHelianthicusDoe";
> +    repo = "shticker_book_unwritten";

That wont work.

```suggestion
    repo = pname;
```

would but I am not a big fan of this. Also repeating the name is not an issue.
