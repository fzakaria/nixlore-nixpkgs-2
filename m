From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03] curl: 7.68.0 -> 7.70.0; apply patches for CVE-2020-8169 and CVE-2020-8177
Date: Wed, 24 Jun 2020 15:11:49 +0000
Message-ID: <91408.rc444969001@nixpkgs.nixlore.dev>
In-Reply-To: <91408.rc444967422@nixpkgs.nixlore.dev>
References: <91408@nixpkgs.nixlore.dev> <91408.rc444967422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91408#discussion_r444969001
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -119,8 +135,8 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "A command line tool for transferring files with URL syntax";
>      homepage    = https://curl.haxx.se/;
> -    maintainers = with maintainers; [ lovek323 ];

Right, it's coming from f1693d6cd5c578bb4ac33f344cf8404126ba14f6. Why not.
