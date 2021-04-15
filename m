From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] guile-commonmark: init at 0.1.2; haunt: init at 0.2.4
Date: Thu, 15 Apr 2021 16:57:02 +0000
Message-ID: <119542.rc614241229@nixpkgs.nixlore.dev>
In-Reply-To: <119542.patch.e3733c89ed72@nixpkgs.nixlore.dev>
References: <119542@nixpkgs.nixlore.dev> <119542.patch.e3733c89ed72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119542#discussion_r614241229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/haunt/default.nix b/pkgs/applications/misc/haunt/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +  buildInputs = [
> +    guile
> +  ];
> +  propagatedBuildInputs = [
> +    guile-commonmark
> +    guile-reader
> +  ];

IIRC the makeWrapper should be enough and propagatedBuildInputs shouldn't be used anymore if not absolutely required.
