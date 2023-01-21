From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.6.4 -> 3.6.6
Date: Sat, 21 Jan 2023 23:40:30 +0000
Message-ID: <212004.rc1083365837@nixpkgs.nixlore.dev>
In-Reply-To: <212004.patch.da89af6e5fc3@nixpkgs.nixlore.dev>
References: <212004@nixpkgs.nixlore.dev> <212004.patch.da89af6e5fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212004#discussion_r1083365837
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -26,15 +26,15 @@
> [...]
>    outputs = [ "out" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "nextcloud";
>      repo = "desktop";
>      rev = "v${version}";
> -    sha256 = "sha256-ZtDgm9xlBQflVXsxjt4bFmRby6ni0wjaGYaoiEWH9Q0=";
> +    sha256 = "sha256-P3LSgrcMZZM0OY3yQz8t3Cf5spJJTB+JTIpoT9U3+xc=";

```suggestion
    hash = "sha256-P3LSgrcMZZM0OY3yQz8t3Cf5spJJTB+JTIpoT9U3+xc=";
```
