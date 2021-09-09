From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-gvm: init at 21.6.0, python3Packages.gvm-tools: init at 21.6.1
Date: Thu, 09 Sep 2021 08:06:57 +0000
Message-ID: <137031.rc705090066@nixpkgs.nixlore.dev>
In-Reply-To: <137031.patch.d51bf751c1dd@nixpkgs.nixlore.dev>
References: <137031@nixpkgs.nixlore.dev> <137031.patch.d51bf751c1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137031#discussion_r705090066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-gvm/default.nix b/pkgs/development/python-modules/python-gvm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "greenbone";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "070qpj2y7834i50lhkkbv93s77j91js06zs1bpbmplppiraxqmyz";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

not poetry-core?
