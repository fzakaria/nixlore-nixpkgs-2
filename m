From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add txredisapi to matrix-synapse dependencies
Date: Sat, 26 Jun 2021 16:21:15 +0000
Message-ID: <128048.rc659187433@nixpkgs.nixlore.dev>
In-Reply-To: <128048.patch.f7f52a4fbf9c@nixpkgs.nixlore.dev>
References: <128048@nixpkgs.nixlore.dev> <128048.patch.f7f52a4fbf9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128048#discussion_r659187433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txredisapi/default.nix b/pkgs/development/python-modules/txredisapi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +  pythonImportsCheck = [ "txredisapi" ];
> +
> +  passthru.tests.unit-tests = nixosTests.txredisapi;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/IlyaSkriblovsky/txredisapi";
> +    description = "non-blocking redis client for python";

description should start with a capital letter.
