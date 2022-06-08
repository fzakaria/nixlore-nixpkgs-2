From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 31.0.0 -> 31.1.0
Date: Wed, 08 Jun 2022 10:50:06 +0000
Message-ID: <176854.rc892210107@nixpkgs.nixlore.dev>
In-Reply-To: <176854.patch.fc96793474dc@nixpkgs.nixlore.dev>
References: <176854@nixpkgs.nixlore.dev> <176854.patch.fc96793474dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176854#discussion_r892210107
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -45,15 +45,15 @@ assert with lib.strings; (
> [...]
> -  version = "31.0.0";
> +  version = "31.1.0";
>  
>    src = fetchFromGitea {
>      domain = "repo.palemoon.org";
>      owner = "MoonchildProductions";
>      repo = "Pale-Moon";
>      rev = "${version}_Release";

```suggestion
    rev = "${version}_Release_build2"; # Remove _build2 on bump > 31.1.0
```
