From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringing-lib: init at 0-unstable-2024-05-31
Date: Fri, 12 Jul 2024 17:26:13 +0000
Message-ID: <210560.rc1676232543@nixpkgs.nixlore.dev>
In-Reply-To: <210560.patch.11d823f2865b@nixpkgs.nixlore.dev>
References: <210560@nixpkgs.nixlore.dev> <210560.patch.11d823f2865b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210560#discussion_r1676232543
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringing-lib/package.nix b/pkgs/by-name/ri/ringing-lib/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "ringing-lib";
> +  version = "unstable-2023-01-14";
> +
> +  src = fetchFromGitHub {
> +    owner = finalAttrs.pname;
> +    repo = finalAttrs.pname;
> +    rev = "2649ca69f24b531cfc67027898c2db2cc778a394";
> +    sha256 = "sha256-Lm9lWH2LTKm1NX34BVa0P0k2Qsz9JUqgNPM6roGmNss=";

```suggestion
    owner = "ringing-lib";
    repo = "ringing-lib";
    rev = "2649ca69f24b531cfc67027898c2db2cc778a394";
    hash = "sha256-Lm9lWH2LTKm1NX34BVa0P0k2Qsz9JUqgNPM6roGmNss=";
```
