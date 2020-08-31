From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qvim: drop it
Date: Mon, 31 Aug 2020 15:04:20 +0000
Message-ID: <96768.rc480191785@nixpkgs.nixlore.dev>
In-Reply-To: <96768.rc480178619@nixpkgs.nixlore.dev>
References: <96768@nixpkgs.nixlore.dev> <96768.rc480178619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96768#discussion_r480191785
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23481,12 +23481,6 @@ in
>      inherit (xorg) libxcb;
>    };
>  
> -  qvim = lowPrio (callPackage ../applications/editors/vim/qvim.nix {

Good idea - done.
