From: "tkellogg" <tkellogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dura: init at 0.1.0
Date: Fri, 07 Jan 2022 17:02:30 +0000
Message-ID: <153803.rc780399952@nixpkgs.nixlore.dev>
In-Reply-To: <153803.patch.8cb070da131c@nixpkgs.nixlore.dev>
References: <153803@nixpkgs.nixlore.dev> <153803.patch.8cb070da131c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153803#discussion_r780399952
X-GitHub-Login: tkellogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "dura";
> +  version = "unstable-2022-01-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "tkellogg";
> +    repo = "dura";
> +    rev = "a41863879772650f2538a978ca926357bae674db";

👍 this rev fixed a big bug. There's no more huge bugs that i'm aware of, but i had wanted to let it bake for a little while before giving anybody any notion that it's stable. With that said, I don't mind if this package is merged, as long as there's no expectation that it's stable.
