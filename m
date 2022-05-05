From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv: init at 4.0.0
Date: Thu, 05 May 2022 20:05:19 +0000
Message-ID: <166581.rc866273543@nixpkgs.nixlore.dev>
In-Reply-To: <166581.patch.a2192e10df52@nixpkgs.nixlore.dev>
References: <166581@nixpkgs.nixlore.dev> <166581.patch.a2192e10df52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166581#discussion_r866273543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ff2mpv/default.nix b/pkgs/applications/misc/ff2mpv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-sxUp/JlmnYW2sPDpIO2/q40cVJBVDveJvbQMT70yjP4=";
> +  };
> +
> +  buildInputs = [ python3 mpv ];
> +
> +  postPatch = ''
> +    patchShebangs .

Can we be more specific which files need patching?
