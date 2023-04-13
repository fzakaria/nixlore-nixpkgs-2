From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.control: update 3.5.1 -> 3.5.2
Date: Thu, 13 Apr 2023 18:28:59 +0000
Message-ID: <226045.rc1165890232@nixpkgs.nixlore.dev>
In-Reply-To: <226045.patch.d77e1a6daf19@nixpkgs.nixlore.dev>
References: <226045@nixpkgs.nixlore.dev> <226045.patch.d77e1a6daf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226045#discussion_r1165890232
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/control/default.nix b/pkgs/development/octave-modules/control/default.nix
> @@ -1,29 +1,41 @@
> [...]
> +  preAutoreconf = ''
> +    pushd src
> +  '';
> +
> +  postAutoreconf = ''
> +    popd
> +  '';
> +

Could you add that explanation as a comment?
