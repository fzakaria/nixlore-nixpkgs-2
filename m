From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zict: disable python 2 and 3.5.
Date: Thu, 10 Sep 2020 08:28:57 +0000
Message-ID: <97605.rc486159585@nixpkgs.nixlore.dev>
In-Reply-To: <97605.rc486030660@nixpkgs.nixlore.dev>
References: <97605@nixpkgs.nixlore.dev> <97605.rc486030660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97605#discussion_r486159585
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
> @@ -38,6 +39,9 @@ buildPythonPackage rec {
>      requests
>    ];
>  
> +  # zict dependency is now python 3.6+ only

Thanks for the review! To clarify: You are saying that marking zict as `pythonOlder "3.6";` is enough?
