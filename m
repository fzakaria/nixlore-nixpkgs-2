From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [No Merge] pythonPackages.*: bump minor versions
Date: Mon, 05 Oct 2020 22:05:51 +0000
Message-ID: <99636.rc499898459@nixpkgs.nixlore.dev>
In-Reply-To: <99636.patch.b90ab189b8b0@nixpkgs.nixlore.dev>
References: <99636@nixpkgs.nixlore.dev> <99636.patch.b90ab189b8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99636#discussion_r499898459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipfsapi/default.nix b/pkgs/development/python-modules/ipfsapi/default.nix
> @@ -8,14 +8,14 @@
> [...]
>    disabled = isPy27;
>  
>    src = fetchFromGitHub {
>      owner = "ipfs";
>      repo = "py-ipfs-api";
>      rev = "0c485544a114f580c65e2ffbb5782efbf7fd9f61";
> -    sha256 = "1v7f77cv95yv0v80gisdh71mj7jcq41xcfip6bqm57zfdbsa0xpn";
> +    sha256 = "0asxl1wjp1g91an3s44rvma1xq2yxcdn94ridpjaazl6mghli9y2";

hmm, this isn't right. should be `rev = version;`
