From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Fri, 06 May 2022 11:54:06 +0000
Message-ID: <171640.rc866753982@nixpkgs.nixlore.dev>
In-Reply-To: <171640.rc866738871@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.rc866738871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r866753982
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/pygtk/default.nix b/pkgs/development/python2-modules/pygtk/default.nix
> @@ -24,6 +24,8 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  outputs = [ "out" "dev" ];

I tried to run some package called `chirp` and it seem to work
