From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tic80: init at 1.0.2164
Date: Thu, 10 Nov 2022 23:19:00 +0000
Message-ID: <200597.rc1019696321@nixpkgs.nixlore.dev>
In-Reply-To: <200597.patch.edba9bfec6e0@nixpkgs.nixlore.dev>
References: <200597@nixpkgs.nixlore.dev> <200597.patch.edba9bfec6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200597#discussion_r1019696321
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tic80/default.nix b/pkgs/development/tools/tic80/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = "TIC-80";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "SnaAhdYoblxKlzTSyfcnvY6u7X6aIJIYWZAXtL2IIXc=";
> +  };
> +
> +  meta = with lib; {
> +    description = "TIC-80 is a free and open source fantasy computer for making, playing and sharing tiny games.";

```suggestion
    description = "TIC-80 is a free and open source fantasy computer for making, playing and sharing tiny games";
```
