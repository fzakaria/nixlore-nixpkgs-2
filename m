From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.readmdict: init at 0.1.1
Date: Thu, 28 Sep 2023 14:46:17 +0000
Message-ID: <257437.rc1340273056@nixpkgs.nixlore.dev>
In-Reply-To: <257437.rc1339307989@nixpkgs.nixlore.dev>
References: <257437@nixpkgs.nixlore.dev> <257437.rc1339307989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257437#discussion_r1340273056
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readmdict/default.nix b/pkgs/development/python-modules/readmdict/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    python-lzo
> +  ];
> +

The test might be trivial, but upstream may chose to add more in the future. Consider using `fetchFromGitHub`
