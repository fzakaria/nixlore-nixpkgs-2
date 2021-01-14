From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Thu, 14 Jan 2021 09:14:33 +0000
Message-ID: <108041.rc557245126@nixpkgs.nixlore.dev>
In-Reply-To: <108041.rc557079201@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.rc557079201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r557245126
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/5.x.nix b/pkgs/development/python-modules/sip/5.x.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "sipbuild" ];
> +
> +  meta = with lib; {
> +    description = "Creates C++ bindings for Python modules";
> +    homepage    = "http://www.riverbankcomputing.co.uk/";
> +    license     = licenses.gpl3Only;

Added me as maintainer.
