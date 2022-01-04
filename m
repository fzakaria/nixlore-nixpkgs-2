From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castxml: 0.4.3 -> 0.4.4
Date: Tue, 04 Jan 2022 19:54:34 +0000
Message-ID: <153415.rc778349126@nixpkgs.nixlore.dev>
In-Reply-To: <153415.rc778292744@nixpkgs.nixlore.dev>
References: <153415@nixpkgs.nixlore.dev> <153415.rc778292744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153415#discussion_r778349126
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
> @@ -64,5 +64,6 @@ stdenv.mkDerivation rec {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

Will it be superceded, then?
