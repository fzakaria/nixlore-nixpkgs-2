From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.7.5 -> 0.7.9
Date: Tue, 12 Jan 2021 12:41:52 +0000
Message-ID: <109097.rc555741622@nixpkgs.nixlore.dev>
In-Reply-To: <109097.rc555735228@nixpkgs.nixlore.dev>
References: <109097@nixpkgs.nixlore.dev> <109097.rc555735228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109097#discussion_r555741622
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.7.9";
>  
>    outputs = [ "out" "dev" ];
>  
>    src = fetchurl {
>      url = "https://kristaps.bsd.lv/lowdown/snapshots/lowdown-${version}.tar.gz";
> -    sha512 = "1wfbrydbk0f0blhg5my3m5gw8bspwh3rdg4w4mcalnrwpypzd4zrggc4aj3zm72c5jikx6pnjb2k9w1s075k84f6q8p8chlzb3s4qd2";
> +    sha512 = "18q8i8lh8w127vzw697n0bzv4mchhna1p4s672hjvy39l3ls8rlj5nwq5npr5fry06yil62sjmq4652vw29r8l49wwk5j82a8l2nr7c";

Because upstream offers sha512 sums which makes updating the hash very convenient, i. e. `nix-hash --type sha512 --to-base32 $(curl https://kristaps.bsd.lv/lowdown/snapshots/lowdown-${version}.tar.gz.sha512 | cut -d' ' -f2)`
