From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-suppression-for-voice: init at 2020-10-12
Date: Mon, 19 Oct 2020 06:46:09 +0000
Message-ID: <100688.rc507508581@nixpkgs.nixlore.dev>
In-Reply-To: <100688.patch.c24433bedb0c@nixpkgs.nixlore.dev>
References: <100688@nixpkgs.nixlore.dev> <100688.patch.c24433bedb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100688#discussion_r507508581
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/noise-suppression-for-voice/default.nix b/pkgs/development/libraries/noise-suppression-for-voice/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/werman/noise-suppression-for-voice";
> +    sha256 = "11pwisbcks7g0mdgcrrv49v3ci1l6m26bbb7f67xz4pr1hai5dwc";
> +    rev = "15bac8f34018184d7d4de1b3b2ba98c433705f6c";
> +  };
> +
> +  buildInputs = [ cmake ];

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages

`cmake` should be in `nativeBuildInputs` if it's a build-time only dependency. :slightly_smiling_face:
