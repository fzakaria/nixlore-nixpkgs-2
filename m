From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rm-improved: init at 0.13.0
Date: Mon, 19 Jul 2021 16:45:39 +0000
Message-ID: <130641.rc672464097@nixpkgs.nixlore.dev>
In-Reply-To: <130641.patch.0b39735cdddc@nixpkgs.nixlore.dev>
References: <130641@nixpkgs.nixlore.dev> <130641.patch.0b39735cdddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130641#discussion_r672464097
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rm-improved/default.nix b/pkgs/applications/misc/rm-improved/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "nivekuil";
> +    repo = "rip";
> +    rev = "0.13.0";
> +    sha256 = "0d065xia4mwdhxkiqfg7pic6scfzipzmsvvx7l6l97w62lzpiqx3";
> +  };
> +
> +  meta = {
> +    description = "rip is a command-line deletion tool focused on safety, ergonomics, and performance";

This description doesn't quite follow the contributing guidelines. See the link in the PR description. Please also check `longDescription`.
