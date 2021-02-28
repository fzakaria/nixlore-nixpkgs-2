From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Sun, 28 Feb 2021 09:02:10 +0000
Message-ID: <114181.rc584262843@nixpkgs.nixlore.dev>
In-Reply-To: <114181.rc581482631@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev> <114181.rc581482631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r584262843
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ring_doorbell/default.nix b/pkgs/development/python-modules/ring_doorbell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, requests
> +, requests-mock
> +, requests_oauthlib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ring_doorbell";
> +  version = "0.6.2";

I think we should package version 7.0.0 and override the version inside of `pkgs/servers/home-assistant/default.nix`.

> Assuming any changes are viewed by a human, perhaps a TODO comment iwould suffice?

They are not, only in case of a build failure.
