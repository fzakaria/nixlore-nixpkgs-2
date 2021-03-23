From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.incapsula-cracker-py3: init at 0.1.8.1
Date: Tue, 23 Mar 2021 22:54:45 +0000
Message-ID: <117412.rc600013213@nixpkgs.nixlore.dev>
In-Reply-To: <117412.patch.f5438fc84e22@nixpkgs.nixlore.dev>
References: <117412@nixpkgs.nixlore.dev> <117412.patch.f5438fc84e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117412#discussion_r600013213
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/incapsula-cracker-py3/default.nix b/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Bypass sites guarded with Incapsula";
> +    homepage = "https://github.com/ziplokk1/incapsula-cracker-py3";
> +    license = licenses.unlicense;

Consider to add yourself as maintainer.
