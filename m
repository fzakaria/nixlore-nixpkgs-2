From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: init at 0.8.5
Date: Fri, 21 Aug 2020 14:43:46 +0000
Message-ID: <95827.rc474743333@nixpkgs.nixlore.dev>
In-Reply-To: <95827.rc474716353@nixpkgs.nixlore.dev>
References: <95827@nixpkgs.nixlore.dev> <95827.rc474716353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95827#discussion_r474743333
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "0.8.5";
> +
> +  disabled = isPy27;
> +
> +  src = fetchFromGitHub {
> +    owner = "PyTorchLightning";
> +    repo = pname;
> +    rev = "${version}";

Done.
