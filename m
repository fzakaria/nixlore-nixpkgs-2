From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{mainline,ea}: {517,1377} -> {546,1480}
Date: Mon, 22 Feb 2021 00:49:38 +0000
Message-ID: <113949.rc579896193@nixpkgs.nixlore.dev>
In-Reply-To: <113949.patch.593c5a89ea4d@nixpkgs.nixlore.dev>
References: <113949@nixpkgs.nixlore.dev> <113949.patch.593c5a89ea4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113949#discussion_r579896193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/default.nix b/pkgs/misc/emulators/yuzu/default.nix
> @@ -4,25 +4,25 @@ let
> [...]
> +    version = "1480";
>      branchName = branch;
>      src = fetchFromGitHub {
>        owner = "pineappleEA";
>        repo = "pineapple-src";
>        rev = "EA-${version}";
> -      sha256 = "0jjddmcqbkns5iqjwqh51hpjviw5j12n49jwfq7xwrsns6vbpqkf";
> +      sha256 = "09mlgflhvvjcffk9mczxfn972w87x90gys9gdp2w92xb7zm72v55";

```suggestion
      sha256 = "0flc5mckmnr9gj8f78nh9nys96inlkqk3rvpgbpl0mhcg6lmlb2g";
```
