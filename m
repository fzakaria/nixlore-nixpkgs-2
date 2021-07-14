From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Wed, 14 Jul 2021 18:08:32 +0000
Message-ID: <128145.rc669841350@nixpkgs.nixlore.dev>
In-Reply-To: <128145.patch.2d083acf666f@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.patch.2d083acf666f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r669841350
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
> @@ -1,13 +1,20 @@
> [...]
>    pname = "tribler";
> -  version = "7.4.4";
> +  version = "7.10.0";
>  
>    src = fetchurl {
>      url = "https://github.com/Tribler/tribler/releases/download/v${version}/Tribler-v${version}.tar.xz";
> -    sha256 = "0hxiyf1k07ngym2p8r1b5mcx1y2crkyz43gi9sgvsvsyijyaff3p";
> +    sha256 = "03pav0fi8rxmbwgn2ywd281wx5dwja1w0ds3wgzagpd7nk8iw6pk";

I'm getting a different hash:

```
$ nix-prefetch-url https://github.com/Tribler/tribler/releases/download/v7.10.0/Tribler-v7.10.0.tar.xz
[3.2 MiB DL]
path is '/nix/store/y7pd7g4011bxxpv4libwis6l9vkajlja-Tribler-v7.10.0.tar.xz'
1x45z23d1cqf0lai7wg5ki7gi2vba5hqk0swhggzplcjwma4wmh9
```
