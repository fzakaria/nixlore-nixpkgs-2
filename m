From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:49:28 +0000
Message-ID: <225401.rc1168567594@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.7ae4d8cff2f0@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.7ae4d8cff2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168567594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/platformsh/default.nix b/pkgs/misc/platformsh/default.nix
> @@ -48,4 +21,4 @@ stdenv.mkDerivation {
>      mainProgram = "platform";
>      platforms = platforms.all;

```suggestion
```
buildPhpProject should default meta.platforms to php.meta.platforms similar to go, rust and python.
