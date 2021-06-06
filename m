From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Sun, 06 Jun 2021 08:35:34 +0000
Message-ID: <125404.rc646097382@nixpkgs.nixlore.dev>
In-Reply-To: <125404.rc646027951@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.rc646027951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r646097382
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "17bsnfjjzv8hx5h397p5pa92l6cqc53i0zjjz2p7bjj3xqzhs45a";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [

Fixed!
