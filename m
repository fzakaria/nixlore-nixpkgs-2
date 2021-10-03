From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2021.7.14-treviso -> 2021.9.14-treviso
Date: Sun, 03 Oct 2021 14:20:24 +0000
Message-ID: <138594.rc720836044@nixpkgs.nixlore.dev>
In-Reply-To: <138594.patch.e5f37f45668b@nixpkgs.nixlore.dev>
References: <138594@nixpkgs.nixlore.dev> <138594.patch.e5f37f45668b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138594#discussion_r720836044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -2,19 +2,19 @@
> [...]
> +  version = "2021.9.14-treviso";
>  
>    src = fetchFromGitHub {
>      owner = "bottlesdevs";
>      repo = pname;
>      rev = version;
> -    sha256 = "0xhfk1ll8vacgrr0kkhynq4bryjhfjs29j824bark5mj9b6lkbix";
> +    hash = "sha256:0wdb6pc9gl6fnmd500smsq303snncaim284wgz7isjwhmwmfyw8m";

```suggestion
    sha256 = "0wdb6pc9gl6fnmd500smsq303snncaim284wgz7isjwhmwmfyw8m";
```
