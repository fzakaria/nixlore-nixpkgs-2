From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgedb: 2022-06-27 -> 1.2.1
Date: Sun, 17 Jul 2022 13:46:46 +0000
Message-ID: <181838.rc922836483@nixpkgs.nixlore.dev>
In-Reply-To: <181838.patch.7bc6ff44b625@nixpkgs.nixlore.dev>
References: <181838@nixpkgs.nixlore.dev> <181838.patch.7bc6ff44b625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181838#discussion_r922836483
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
> @@ -17,16 +17,16 @@
> [...]
> +  version = "1.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "edgedb";
>      repo = "edgedb-cli";
> -    rev = "3c65c8bf0a09988356ad477d0ae234182f809b0a";
> -    sha256 = "sha256-UqoRa5ZbPJEHo9wyyygrN1ssorgY3cLw/mMrCDXr4gw=";
> +    rev = "47c32df578c827ef292029569b8cf7bc3ef8bd6c";

```suggestion
    rev = "v${version}";
```
