From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morsel: init at 0.1.0
Date: Thu, 16 Dec 2021 21:47:50 +0000
Message-ID: <151015.rc770942850@nixpkgs.nixlore.dev>
In-Reply-To: <151015.rc770933930@nixpkgs.nixlore.dev>
References: <151015@nixpkgs.nixlore.dev> <151015.rc770933930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151015#discussion_r770942850
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/morsel/default.nix b/pkgs/tools/text/morsel/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "morsel";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SamLee514";
> +    repo = "morsel";
> +    rev = "237fef779999718c2f7d1d93f89f7cdc885e0092";

Because the license file didn't exist at the tag
