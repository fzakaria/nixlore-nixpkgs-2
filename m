From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rivercarro: 0.1.4 -> 0.2.1
Date: Wed, 22 Feb 2023 14:03:34 +0000
Message-ID: <215719.rc1114368706@nixpkgs.nixlore.dev>
In-Reply-To: <215719.rc1114158445@nixpkgs.nixlore.dev>
References: <215719@nixpkgs.nixlore.dev> <215719.rc1114158445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215719#discussion_r1114368706
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
> @@ -46,4 +51,3 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ kraem ];

Yeah, I'm not sure why it's failing now on aarch64-linux either. I've marked it as broken and will let someone who actually uses this package decide if they care to fix it.
