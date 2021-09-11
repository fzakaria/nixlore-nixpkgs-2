From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loksh: init at 6.9
Date: Sat, 11 Sep 2021 06:42:17 +0000
Message-ID: <137319.rc706572193@nixpkgs.nixlore.dev>
In-Reply-To: <137319.rc706555363@nixpkgs.nixlore.dev>
References: <137319@nixpkgs.nixlore.dev> <137319.rc706555363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137319#discussion_r706572193
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/loksh/default.nix b/pkgs/shells/loksh/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "loksh";
> +  version = "6.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "dimkr";
> +    repo = pname;
> +    rev = "${version}";

thanks for the suggestion. made the change.
