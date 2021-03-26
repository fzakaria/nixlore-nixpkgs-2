From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.incapsula-cracker-py3: init at 0.1.8.1
Date: Fri, 26 Mar 2021 22:30:11 +0000
Message-ID: <117412.rc602615491@nixpkgs.nixlore.dev>
In-Reply-To: <117412.rc600013213@nixpkgs.nixlore.dev>
References: <117412@nixpkgs.nixlore.dev> <117412.rc600013213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117412#discussion_r602615491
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

Indeed -> https://nixos.org/manual/nixpkgs/unstable/#reviewing-contributions-new-packages
