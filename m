From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamdeck-ui: 2.0.4 -> 2.0.6
Date: Sun, 25 Sep 2022 15:38:24 +0000
Message-ID: <192872.rc979422552@nixpkgs.nixlore.dev>
In-Reply-To: <192872.patch.d1f775497841@nixpkgs.nixlore.dev>
References: <192872@nixpkgs.nixlore.dev> <192872.patch.d1f775497841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192872#discussion_r979422552
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "2.0.6";
>  
>    src = fetchFromGitHub {
>      repo = pname;
>      owner = "timothycrosley";
>      rev = "v${version}";
> -    hash = "sha256-NV4BkHEgfxIOuLfmn0vcPNqivmHLD6v7jLdLZgnrb0Q=";
> +    sha256 = "sha256-5dk+5oefg5R68kv038gsZ2p5ixmpj/vBLBp/V7Sdos8=";

nit: I had thought `hash` was preferred when using this format? It looks like it doesn't matter now, because the build fetches the source correctly.
