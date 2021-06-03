From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter 2.0.3 -> 2.2.1
Date: Thu, 03 Jun 2021 14:33:05 +0000
Message-ID: <125488.rc644846499@nixpkgs.nixlore.dev>
In-Reply-To: <125488.patch.d05d2113bbd3@nixpkgs.nixlore.dev>
References: <125488@nixpkgs.nixlore.dev> <125488.patch.d05d2113bbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125488#discussion_r644846499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -4,18 +4,18 @@ let
> [...]
>    stable = mkFlutter rec {
>      inherit dart version;
>      pname = "flutter";
>      src = fetchurl {
> -      url = "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";
> -      sha256 = "14a63cpkp78rgymmlrppds69jsrdarg33dr43nb7s61r0xfh9icm";
> +      url =
> +        "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";

```suggestion
      url = "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";
```

I would suggest using nixpkgs-fmt instead of nix-fmt.
