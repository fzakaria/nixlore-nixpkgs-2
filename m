From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Thu, 11 Aug 2022 20:55:52 +0000
Message-ID: <185858.rc943932848@nixpkgs.nixlore.dev>
In-Reply-To: <185858.rc943816951@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.rc943816951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r943932848
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  version = "0.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Soundux";
> +    repo = "Soundux";
> +    rev = version;
> +    sha256 = "sha256-aSCsg6nJt6F+6O7UeXnvYva0vllTfsxK/cjaeOhObZY=";
> +    fetchSubmodules = true;

I will add derivations for all the dependencies that are not already in nixpkgs, and not fetch the submodules.
