From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:13:42 +0000
Message-ID: <207188.rc1055854859@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.7cb68c8fbcd6@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.7cb68c8fbcd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055854859
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rkm-codes/default.nix b/pkgs/development/python-modules/rkm-codes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "KenKundert";
> +    repo = "rkm_codes";
> +    rev = "v${version}";
> +    sha256 = "sha256-r4F72iHxH7BoPtgYm1RD6BeSZszKRrpeBQccmT4wzuw=";
> +  };
> +  buildInputs = [ pytest-runner ];

`pytest-runner` can in most cases be patched out.
