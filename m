From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 20 Feb 2023 14:01:38 +0000
Message-ID: <216245.rc1111996550@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1111984063@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1111984063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1111996550
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/sources.nix b/pkgs/applications/system/howdy/sources.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "unstable-2022-04-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "boltgolt";
> +    repo = "howdy";
> +    rev = "1c5dab4e1c15a8da4464ff2433e383de53d56009";
> +    hash = "sha256-/E50j5JrVz+kCB3sAb3qdyL3QMInQ4Bxhwh6DPTf7kE=";
> +  };

They were used when `howdy` and `howdy_pam` were separate. I'll take care of it.
