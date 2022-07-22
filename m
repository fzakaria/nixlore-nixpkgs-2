From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psipred: init at 4.0
Date: Fri, 22 Jul 2022 02:19:11 +0000
Message-ID: <182336.rc927234105@nixpkgs.nixlore.dev>
In-Reply-To: <182336.patch.bb4fc0f6a219@nixpkgs.nixlore.dev>
References: <182336@nixpkgs.nixlore.dev> <182336.patch.bb4fc0f6a219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182336#discussion_r927234105
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/psipred/default.nix b/pkgs/applications/science/biology/psipred/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1frxpnrxkhj968k0w6r4npsn5g0jjd0bx6wmb68yqbqkns1qfrgf";
> +  };
> +
> +  buildInputs = [ blast tcsh ];
> +
> +  prePatch = ''

`postPatch` is most commonly used.
