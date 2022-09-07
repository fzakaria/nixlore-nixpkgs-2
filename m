From: "jcs090218" <jcs090218@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eask: init at 0.6.43
Date: Wed, 07 Sep 2022 03:22:41 +0000
Message-ID: <189789.rc964345359@nixpkgs.nixlore.dev>
In-Reply-To: <189789.patch.9961e915b3a5@nixpkgs.nixlore.dev>
References: <189789@nixpkgs.nixlore.dev> <189789.patch.9961e915b3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189789#discussion_r964345359
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -125,6 +125,10 @@ final: prev: {
>      meta = oldAttrs.meta // { broken = true; }; # use the top-level package instead
>    });
>  
> +  eask = prev."@emacs-eask/cli".override {
> +    name = "eask";
> +  };

@thiagokokada You mean something like this?
