From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 31 May 2020 18:41:07 +0000
Message-ID: <89192.rc432972908@nixpkgs.nixlore.dev>
In-Reply-To: <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r432972908
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      url = "https://github.com/umlaeute/Gem/commit/343a486c2b5c3427696f77aeabdff440e6590fc7.diff";
> +      sha256 = "0gkzxv80rgg8lgp9av5qp6xng3ldhnbjz9d6r7ym784fw8yx41yj";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig

Sorry for not noticing this before, but there's this "thing" that `pkg-config` (which is an alias) should now be used.
