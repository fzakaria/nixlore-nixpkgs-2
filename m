From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Mon, 21 Feb 2022 12:45:36 +0000
Message-ID: <161221.rc811093821@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r888635175@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r888635175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r811093821
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +src = fetchurl {
> +url = "https://assets.unigine.com/d/Unigine_Heaven-4.0.run";
> +     sha256 = "19rndwwxnb9k2nw9h004hyrmr419471s0fp25yzvvc6rkd521c0v";
> +  };
> + unpackPhase = "true";
> +
> +lgl = libGL;
> +opl = openal;

There is no need to define extra variables for these, just refer to the packages directly where they are needed.
