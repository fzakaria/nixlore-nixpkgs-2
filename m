From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.lxml: 4.8.0 -> 4.9.0
Date: Tue, 31 May 2022 20:53:35 +0000
Message-ID: <175527.rc886121734@nixpkgs.nixlore.dev>
In-Reply-To: <175527@nixpkgs.nixlore.dev>
References: <175527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175527#discussion_r886121734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "4.9.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "lxml-${version}";
> -    sha256 = "sha256-ppyLn8B0YFQivRCOE8TjKGdDDQHbb7UdTUkevznoVC8=";
> +    sha256 = "sha256-swOyN6kUE4qg+xlzl36HTDff+/jUa6zi3ubPmeI6U9Y=";

```suggestion
    sha256 = "sha256-3bPyfsiJGDNB0MPw4OhATRnsM3I8ThZwvPWI+easgNo=";
```
lets wait a day or two if they move the tag again
