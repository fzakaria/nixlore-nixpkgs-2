From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.21.0 -> 2.22.0
Date: Tue, 03 Oct 2023 18:47:00 +0000
Message-ID: <258454.rc1344566759@nixpkgs.nixlore.dev>
In-Reply-To: <258454.rc1344317326@nixpkgs.nixlore.dev>
References: <258454@nixpkgs.nixlore.dev> <258454.rc1344317326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258454#discussion_r1344566759
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18882,8 +18882,6 @@ with pkgs;
>  
>    black = with python3Packages; toPythonApplication black;
>  
> -  blackfire = callPackage ../development/tools/misc/blackfire { };

I didn't know about that info, thanks!

Note that point 2 says that manual migration is fine if the code is worked on anyway (like a package update).
