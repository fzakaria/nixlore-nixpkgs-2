From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3-openvino: init at 2021.2
Date: Sun, 11 Apr 2021 19:39:52 +0000
Message-ID: <116114.rc611236334@nixpkgs.nixlore.dev>
In-Reply-To: <116114.rc609132032@nixpkgs.nixlore.dev>
References: <116114@nixpkgs.nixlore.dev> <116114.rc609132032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116114#discussion_r611236334
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4821,6 +4821,11 @@ in {
>  
>    opentracing = callPackage ../development/python-modules/opentracing { };
>  
> +  openvino = disabledIf isPy27 (toPythonModule (pkgs.openvino.override {
> +    inherit (self) python cython;

done!
