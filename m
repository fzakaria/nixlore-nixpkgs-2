From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Thu, 10 Aug 2023 19:02:37 +0000
Message-ID: <212328.rc1290565803@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1290565803
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/tools.nix b/pkgs/development/libraries/flutter-engine/tools.nix
> @@ -0,0 +1,54 @@
> [...]
> +    targetPlatform = hostPlatform;
> +  };
> +in
> +{
> +  depot_tools = fetchgit {
> +    url = "https://chromium.googlesource.com/chromium/tools/depot_tools.git";
> +    rev = depot_toolsCommit;
> +    sha256 = depot_toolsHash;

```suggestion
    hash = depot_toolsHash;
```
