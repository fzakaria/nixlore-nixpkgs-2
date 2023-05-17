From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labgrid: 0.4.1 -> 23.0.1
Date: Wed, 17 May 2023 09:00:54 +0000
Message-ID: <229883.rc1196176837@nixpkgs.nixlore.dev>
In-Reply-To: <229883.rc1196077985@nixpkgs.nixlore.dev>
References: <229883@nixpkgs.nixlore.dev> <229883.rc1196077985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229883#discussion_r1196176837
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -48,6 +49,7 @@ buildPythonPackage rec {
>      packaging
>      pexpect
>      pyserial
> +    pytest

We use the pytest directive to enforce a minimum pytest version within labgrid. But this can be removed for NixOS since we know pytest is new enough.
