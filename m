From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twtxt: init at 0.1.0
Date: Sun, 29 Nov 2020 17:02:16 +0000
Message-ID: <105378.rc532237156@nixpkgs.nixlore.dev>
In-Reply-To: <105378.patch.9839c519c6ce@nixpkgs.nixlore.dev>
References: <105378@nixpkgs.nixlore.dev> <105378.patch.9839c519c6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105378#discussion_r532237156
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twtxt/default.nix b/pkgs/applications/networking/twtxt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "15jhfnhpk34nmad04f7xz1w041dba8cn17hq46p9n5sarjgkjiiw";
> +  };
> +
> +  vendorSha256 = "1lnf8wd2rv9d292rp8jndfdg0rjs6gfw0yg49l9spw4yzifnd7f7";
> +
> +  # Seems to have been put there during build.
> +  postInstall = ''
> +    rm $out/bin/tests

Another way to do this (preferably) is to specify the subPackages to restrict what it's building
