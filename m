From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jefferson: init at 0.4.2
Date: Fri, 24 Feb 2023 11:55:01 +0000
Message-ID: <217843.rc1116886479@nixpkgs.nixlore.dev>
In-Reply-To: <217843.rc1116339314@nixpkgs.nixlore.dev>
References: <217843@nixpkgs.nixlore.dev> <217843.rc1116339314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217843#discussion_r1116886479
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cstruct/default.nix b/pkgs/development/python-modules/cstruct/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';

applied
