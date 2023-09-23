From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission, transmission_4: set mainProgram and restore nixosTests
Date: Sat, 23 Sep 2023 10:22:51 +0000
Message-ID: <256866.rc1334960933@nixpkgs.nixlore.dev>
In-Reply-To: <256866.patch.a19f1accc30d@nixpkgs.nixlore.dev>
References: <256866@nixpkgs.nixlore.dev> <256866.patch.a19f1accc30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256866#discussion_r1334960933
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -33,28 +34,21 @@
> [...]
>    inherit version;
>  
>    src = fetchFromGitHub {
>      owner = "transmission";
>      repo = "transmission";
>      rev = version;
> -    sha256 = "0ccg0km54f700x9p0jsnncnwvfnxfnxf7kcm7pcx1cj0vw78924z";
> +    sha256 = "sha256-Sz3+5VvfOgET1aiormEnBOrF+yN79tiSQvjLAoGqTLw=";

```suggestion
    hash = "sha256-Sz3+5VvfOgET1aiormEnBOrF+yN79tiSQvjLAoGqTLw=";
```
