From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: 2.7.4 -> 2.7.5
Date: Thu, 03 Aug 2023 19:12:39 +0000
Message-ID: <247015.rc1283616137@nixpkgs.nixlore.dev>
In-Reply-To: <247015.patch.ff2026987f5e@nixpkgs.nixlore.dev>
References: <247015@nixpkgs.nixlore.dev> <247015.patch.ff2026987f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247015#discussion_r1283616137
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
>      owner = "MCJack123";
>      repo = "craftos2";
>      rev = "v${version}";
> -    sha256 = "sha256-9XMc7zmtPxlt3WgS93lUJNMFtUJ/llG9SFGtgdFqZEA=";
> +    sha256 = "sha256-t2yhSuNPFCF2NaQFWuN9Nos5ZPinAvecV6EZNO0Cy9I=";

```suggestion
    hash = "sha256-t2yhSuNPFCF2NaQFWuN9Nos5ZPinAvecV6EZNO0Cy9I=";
```
