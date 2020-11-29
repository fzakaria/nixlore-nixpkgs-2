From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backblaze: 2.0.2 -> 2.1.0
Date: Sun, 29 Nov 2020 19:32:40 +0000
Message-ID: <105390.rc532255133@nixpkgs.nixlore.dev>
In-Reply-To: <105390.patch.daf4944dd5cb@nixpkgs.nixlore.dev>
References: <105390@nixpkgs.nixlore.dev> <105390.patch.daf4944dd5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105390#discussion_r532255133
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -1,34 +1,28 @@
> [...]
> -    nose
> -  ];
> -
> -  # doCheck = false;
> -  checkPhase = ''
> -    nosetests
> -  '';
> +  # Nosetests/pytest are failing on this release

You should say which release, so we don't keep this forever.
