From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Mon, 02 Oct 2023 05:28:32 +0000
Message-ID: <255688.rc1342291789@nixpkgs.nixlore.dev>
In-Reply-To: <255688.rc1342288612@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.rc1342288612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342291789
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "yunfachi";
> +    repo = "yunfaAvatar";
> +    rev = version;
> +    hash = "sha256-s381fD+Zr4CdeHCz8glvC+0wnDiFzn32/iFSrc5p05U=";
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [bash imagemagick];

`imagemagick` here, https://github.com/yunfachi/yunfaAvatar/blob/be8d383b6eba41a37e52f0e3128ed3a234d4875f/utils/avatar.sh#L31

(also the whole things a bash script)
