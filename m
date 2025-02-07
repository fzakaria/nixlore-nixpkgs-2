From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-jtalk: init at 1.11
Date: Fri, 07 Feb 2025 20:21:32 +0000
Message-ID: <203607.rc1947137990@nixpkgs.nixlore.dev>
In-Reply-To: <203607.patch.64e40e3f50cb@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev> <203607.patch.64e40e3f50cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607#discussion_r1947137990
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-jtalk/package.nix b/pkgs/by-name/op/open-jtalk/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-IP3GrrbHV4ZgNKvBdYIFc9tD5ChHB8hm/NAsjsGN5x8=";
> +  };
> +
> +  # set defaults for dictionary and voice files
> +  patches = [
> +    ./dic-path.patch
> +    ./voice-path.patch
> +  ];

Try using `substituteInPlace --replace-fail` to avoid committing patch files
