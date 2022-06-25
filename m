From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.rapidfuzz: 2.0.11 -> 2.0.15
Date: Sat, 25 Jun 2022 21:34:45 +0000
Message-ID: <179093.rc906726335@nixpkgs.nixlore.dev>
In-Reply-To: <179093.patch.ade62d2d44d2@nixpkgs.nixlore.dev>
References: <179093@nixpkgs.nixlore.dev> <179093.patch.ade62d2d44d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179093#discussion_r906726335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidfuzz-cpp/default.nix b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
> @@ -7,24 +7,19 @@
> [...]
>      owner = "maxbachmann";
>      repo = "rapidfuzz-cpp";
>      rev = "v${version}";
> -    hash = "sha256-Tf7nEMXiem21cvQHPnYnCvOOLg0KBBnNQDaYIcHcm2g=";
> +    hash = "sha256-8SJU+ERFRGkbGBmGJa5Ypetc3LPeytg5pR4S29RkvR8=";
>    };
>  
>    patches = lib.optionals doCheck [

```suggestion
  patches = [
```

doCheck is always true
