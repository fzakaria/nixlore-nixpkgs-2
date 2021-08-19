From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-agent: init at 1.0.2
Date: Thu, 19 Aug 2021 18:55:39 +0000
Message-ID: <134764.rc692400777@nixpkgs.nixlore.dev>
In-Reply-To: <134764.rc692361476@nixpkgs.nixlore.dev>
References: <134764@nixpkgs.nixlore.dev> <134764.rc692361476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134764#discussion_r692400777
X-GitHub-Login: kalbasit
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

done.
