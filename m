From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muchsync: 5 -> 6
Date: Sat, 19 Nov 2022 05:42:44 +0000
Message-ID: <201794.rc1027039317@nixpkgs.nixlore.dev>
In-Reply-To: <201794.patch.35fcc584e48c@nixpkgs.nixlore.dev>
References: <201794@nixpkgs.nixlore.dev> <201794.patch.35fcc584e48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201794#discussion_r1027039317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/muchsync.nix b/pkgs/applications/networking/mailreaders/notmuch/muchsync.nix
> @@ -2,14 +2,14 @@
> [...]
>    };
>    src = fetchurl {
>      url = "http://www.muchsync.org/src/${pname}-${version}.tar.gz";
> -    sha256 = "1k2m44pj5i6vfhp9icdqs42chsp208llanc666p3d9nww8ngq2lb";
> +    sha256 = "Cz3jtNiF7bn4h6B9y8i1luf+8gOMYeaCz6VaE/pM6eg=";
>    };
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ notmuch openssl sqlite xapian zlib ];

The ordering of this is a bit wild.
