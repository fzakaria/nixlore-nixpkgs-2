From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lox: init at 0.11.0
Date: Sun, 08 Jan 2023 20:08:35 +0000
Message-ID: <208653.rc1064195519@nixpkgs.nixlore.dev>
In-Reply-To: <208653.rc1064195061@nixpkgs.nixlore.dev>
References: <208653@nixpkgs.nixlore.dev> <208653.rc1064195061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208653#discussion_r1064195519
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  version = "0.11.0";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "BrianPugh";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-kXfFRIFI1OcbDc1LujbFo/Iqg7pgwtXLkIcIFA9nehs=";

thanks for the review! updated!
