From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3wm.i3-auto-layout: init at 0.2.0
Date: Wed, 31 Mar 2021 11:18:54 +0000
Message-ID: <117870.rc604809566@nixpkgs.nixlore.dev>
In-Reply-To: <117870.patch.38a5da70882b@nixpkgs.nixlore.dev>
References: <117870@nixpkgs.nixlore.dev> <117870.patch.38a5da70882b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117870#discussion_r604809566
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/auto-layout.nix b/pkgs/applications/window-managers/i3/auto-layout.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "i3-auto-layout";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "chmln";
> +    repo = pname;
> +    rev = "v{version}";

```suggestion
    rev = "v${version}";
```
