From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass-embedded: init at 1.62.1
Date: Thu, 27 Apr 2023 06:17:49 +0000
Message-ID: <227286.rc1178672260@nixpkgs.nixlore.dev>
In-Reply-To: <227286.patch.b7b2b2ad28d1@nixpkgs.nixlore.dev>
References: <227286@nixpkgs.nixlore.dev> <227286.patch.b7b2b2ad28d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227286#discussion_r1178672260
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dart-sass-embedded/default.nix b/pkgs/misc/dart-sass-embedded/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, stdenvNoCC
> +, fetchurl
> +, autoPatchelfHook
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "dart-sass-embedded";
> +  version = "1.62.0";

```suggestion
  version = "1.62.1";
```

Has been released yesterday :^)
https://github.com/sass/dart-sass-embedded/releases/tag/1.62.1
