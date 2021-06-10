From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Thu, 10 Jun 2021 19:41:23 +0000
Message-ID: <125427.rc649476906@nixpkgs.nixlore.dev>
In-Reply-To: <125427.rc649476056@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.rc649476056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r649476906
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +          useDune2 = true;
> +          meta = with lib; {
> +            description = "Libraries for building and testing native Reason programs";
> +            downloadPage = "https://github.com/reasonml/reason-native";
> +            homepage = "https://reason-native.com/";
> +            license = licenses.mit;
> +            maintainers = with maintainers; [ superherointj ];
> +          } // mkIf prepkg.meta prepkg.meta;

Suggestion: `// (prepkg.meta or {})`
