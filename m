From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Wed, 19 Aug 2020 12:06:42 +0000
Message-ID: <95797.rc472978278@nixpkgs.nixlore.dev>
In-Reply-To: <95797.patch.983f28360067@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev> <95797.patch.983f28360067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#discussion_r472978278
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hivelytracker/default.nix b/pkgs/applications/audio/hivelytracker/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    owner = "pete-gordon";
> +    repo = "hivelytracker";
> +    rev = "35e0dba0858b4cc9aa0c6e66b6e861a14375e600";
> +    sha256 = "0f4v7g2z8dj7vdmqk3h9psldpg8q2qhi2mn9fs43qfpmvdk4hkq2";
> +  };
> +
> +  # https://github.com/pete-gordon/hivelytracker/pull/42
> +  patches = [(fetchpatch {

Well, they merged it fast :D removing this now...
