From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gay: init at 1.2.8
Date: Sun, 05 Dec 2021 05:09:04 +0000
Message-ID: <134375.rc762511525@nixpkgs.nixlore.dev>
In-Reply-To: <134375.patch.2fb830b80147@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev> <134375.patch.2fb830b80147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375#discussion_r762511525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "gay";
> +  version = "1.2.8";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "07ay0xjjjrm7qxz4c10s5mn2029rqq4m5ai26ypi5dh91al0g0pz";
> +  };
> +
> +  doCheck = false;

Can we run the tests inside the tests directory?
