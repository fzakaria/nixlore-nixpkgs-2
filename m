From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fdroidserver: 1.1.9 -> 2.0.3
Date: Sun, 11 Jul 2021 17:34:34 +0000
Message-ID: <129931.rc667512897@nixpkgs.nixlore.dev>
In-Reply-To: <129931.patch.cc79de7c3fbb@nixpkgs.nixlore.dev>
References: <129931@nixpkgs.nixlore.dev> <129931.patch.cc79de7c3fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129931#discussion_r667512897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -4,14 +4,14 @@
> [...]
>      owner = "fdroid";
>      repo = "fdroidserver";
>      rev = version;
> -    sha256 = "098dcg8jdi4q1prfjmd2lbhcyzb8fmmfhbxhid4kqx8vcv7r0iql";
> +    sha256 = "sha256-/tX45t/DsWd0/R9VJJsqNjoOkgGIvqvq05YaVp0pLf0=";
>    };
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
Also ``pyasn1-modules`` no longer matches.
