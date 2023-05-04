From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Gaupol application
Date: Thu, 04 May 2023 13:59:58 +0000
Message-ID: <229802.rc1185064493@nixpkgs.nixlore.dev>
In-Reply-To: <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
References: <229802@nixpkgs.nixlore.dev> <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229802#discussion_r1185064493
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gaupol/default.nix b/pkgs/applications/video/gaupol/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  checkInputs = [
> +    glibcLocales
> +  ];
> +
> +  checkPhase = ''
> +    env HOME=$TEMPDIR  \
> +      LC_ALL=en_US.UTF-8 \
> +      echo "ok"

What??
