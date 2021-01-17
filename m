From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohomekit: init at 0.2.60
Date: Sun, 17 Jan 2021 08:37:55 +0000
Message-ID: <108505.rc559097875@nixpkgs.nixlore.dev>
In-Reply-To: <108505.patch.08bda74d2a5a@nixpkgs.nixlore.dev>
References: <108505@nixpkgs.nixlore.dev> <108505.patch.08bda74d2a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108505#discussion_r559097875
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Jc2k";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "03llk5i22hq163x568kz0qar5h0sda8f8cxbmgya6z2dcxv0a83p";
> +  };
> +
> +  nativeBuildInputs = [ poetry ];

Another case for the `poetry-core` dance, you know how it goes.

https://github.com/NixOS/nixpkgs/issues/103325
