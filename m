From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godns: init at 2.5
Date: Thu, 07 Oct 2021 04:50:27 +0000
Message-ID: <140827.rc723846253@nixpkgs.nixlore.dev>
In-Reply-To: <140827.rc723834451@nixpkgs.nixlore.dev>
References: <140827@nixpkgs.nixlore.dev> <140827.rc723834451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140827#discussion_r723846253
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/godns/default.nix b/pkgs/tools/networking/godns/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoModule rec {
> +  pname = "godns";
> +  version = "2.5";
> +  src = fetchgit {
> +    url = "https://github.com/TimothyYe/godns";
> +    rev = "v${version}";
> +    sha256 = "sha256-ia0FmV2KlFPh9gmKOqVxiStgmBbX9vUIc7KllpUt44Q=";
> +  };

Thank you! I have changed it to using `fetchFromGitHub`.
