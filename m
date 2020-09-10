From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zict: disable python 2 and 3.5.
Date: Thu, 10 Sep 2020 02:21:50 +0000
Message-ID: <97605.rc486023708@nixpkgs.nixlore.dev>
In-Reply-To: <97605.patch.b2a4fd6aa98c@nixpkgs.nixlore.dev>
References: <97605@nixpkgs.nixlore.dev> <97605.patch.b2a4fd6aa98c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97605#discussion_r486023708
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
> @@ -38,6 +39,9 @@ buildPythonPackage rec {
>      requests
>    ];
>  
> +  # zict dependency is now python 3.6+ only

Wording is a little confusing, implies that it would support e.g. py3.5 if not for zict. Maybe just say is python 3.6+ only, though that's implied by ``disabled=pythonOlder 3.6``
