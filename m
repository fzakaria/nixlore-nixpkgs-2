From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: 1.3.2 -> 1.3.10
Date: Mon, 02 May 2022 18:29:57 +0000
Message-ID: <162931.rc863082215@nixpkgs.nixlore.dev>
In-Reply-To: <162931.patch.2d23275e050e@nixpkgs.nixlore.dev>
References: <162931@nixpkgs.nixlore.dev> <162931.patch.2d23275e050e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162931#discussion_r863082215
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/skytemple/default.nix b/pkgs/applications/misc/skytemple/default.nix
> @@ -2,13 +2,13 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "skytemple";
> -  version = "1.3.2";
> +  version = "1.3.9";

```suggestion
  version = "1.3.10";
```

This should actually have 1.3.10 (also, update checksum, obviously).
