From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: 2.3.5.1 -> 2.4.2
Date: Sat, 02 Jan 2021 21:19:02 +0000
Message-ID: <108251.rc550922389@nixpkgs.nixlore.dev>
In-Reply-To: <108251.rc550917896@nixpkgs.nixlore.dev>
References: <108251@nixpkgs.nixlore.dev> <108251.rc550917896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108251#discussion_r550922389
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bowtie2/default.nix b/pkgs/applications/science/biology/bowtie2/default.nix
> @@ -1,26 +1,26 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1l1f0yhjqqvy4lpxfml1xwv7ayimwbpzazvp0281gb4jb5f5mr1a";
> +    sha256 = "11apzq7l1lk3yxw97g9dfr0gwnvfh58x6apifcblgd66gbip3y1y";
>    };
>  
> -  buildInputs = [ zlib tbb python perl ];
> +  buildInputs = [ zlib tbb python3 perl ];

cmake support added in 9139eb5aeeb11cd3bce46f8c8a4984698331b56e

I also removed perl/python from the commit, because it was not used during the build
