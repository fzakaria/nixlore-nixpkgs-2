From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offpunk: init at 1.4
Date: Sat, 02 Jul 2022 13:39:52 +0000
Message-ID: <179888.rc912364091@nixpkgs.nixlore.dev>
In-Reply-To: <179888.patch.31c14633431c@nixpkgs.nixlore.dev>
References: <179888@nixpkgs.nixlore.dev> <179888.patch.31c14633431c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179888#discussion_r912364091
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pillow
> +    readability-lxml
> +    requests
> +    setproctitle
> +  ]);
> +  otherDependencies = [ timg less ];
> +in
> +stdenv.mkDerivation (finalAttrs: {

/me being curious:

This is the new way to get rid of `rec`?
