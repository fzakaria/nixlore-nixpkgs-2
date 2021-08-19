From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-agent: init at 1.0.2
Date: Thu, 19 Aug 2021 17:56:55 +0000
Message-ID: <134764.rc692361476@nixpkgs.nixlore.dev>
In-Reply-To: <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
References: <134764@nixpkgs.nixlore.dev> <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134764#discussion_r692361476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-YH/cqQOVy5s6dTp2JwxM3s4xRTXgwhOr00whtHAwZZI=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli ];
> +
> +  # no tests
> +  doCheck = false;

Missing pthonImportsCheck.
