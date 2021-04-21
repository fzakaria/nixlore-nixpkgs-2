From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoekt: init at unstable-2021-03-17
Date: Wed, 21 Apr 2021 00:26:15 +0000
Message-ID: <120005.rc617120312@nixpkgs.nixlore.dev>
In-Reply-To: <120005.patch.72efc3be00d4@nixpkgs.nixlore.dev>
References: <120005@nixpkgs.nixlore.dev> <120005.patch.72efc3be00d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120005#discussion_r617120312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/zoekt/default.nix b/pkgs/tools/text/zoekt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "JdORh6bRdHsAYwsmdKY0OUavXfu3HsPQFkQjRBkcMBo=";
> +  };
> +
> +  vendorSha256 = "d+Xvl6fleMO0frP9qr5tZgkzsnH5lPELwmEQEspD22M=";
> +
> +  checkInputs = [
> +    git
> +  ];

That should be part of the buildGoModule env.
