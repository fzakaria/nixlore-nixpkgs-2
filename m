From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: init at 3.2.0
Date: Tue, 18 Oct 2022 17:28:58 +0000
Message-ID: <193038.rc998521078@nixpkgs.nixlore.dev>
In-Reply-To: <193038.rc998516387@nixpkgs.nixlore.dev>
References: <193038@nixpkgs.nixlore.dev> <193038.rc998516387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193038#discussion_r998521078
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tomlplusplus";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "marzer";
> +    repo = pname;
> +    rev = "4b166b69f28e70a416a1a04a98f365d2aeb90de8";

But tags could be replaced after the fact. Wouldn't that break reproducability?
