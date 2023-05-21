From: "heinwol" <heinwol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipboard-jh: fixed broken system clipboard integration
Date: Sun, 21 May 2023 17:10:36 +0000
Message-ID: <233262.rc1199799403@nixpkgs.nixlore.dev>
In-Reply-To: <233262.rc1199799103@nixpkgs.nixlore.dev>
References: <233262@nixpkgs.nixlore.dev> <233262.rc1199799103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233262#discussion_r1199799403
X-GitHub-Login: heinwol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clipboard-jh/default.nix b/pkgs/tools/misc/clipboard-jh/default.nix
> @@ -45,6 +46,10 @@ stdenv.mkDerivation rec {
>      "-DINSTALL_PREFIX=${placeholder "out"}"
>    ];
>  
> +  postFixup = ''

Oh, yeah, that makes sense :)
