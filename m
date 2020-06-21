From: "jduan" <jduan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmod: init at 0.4.0
Date: Sun, 21 Jun 2020 20:30:43 +0000
Message-ID: <91196.rc443254242@nixpkgs.nixlore.dev>
In-Reply-To: <91196.rc443246405@nixpkgs.nixlore.dev>
References: <91196@nixpkgs.nixlore.dev> <91196.rc443246405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91196#discussion_r443254242
X-GitHub-Login: jduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/fastmod/default.nix b/pkgs/tools/text/fastmod/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "facebookincubator";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0089a17h0wgan3fs6x1la35lzjs1pib7p81wqkh3zcwvx8ffa8z8";
> +  };
> +
> +  cargoSha256 = "0i5i9hsqynb7c1wv63p7y9k7yfl7iz67favrml97gy8l0dzi0666";

Sorry, I should've tried "nix-build" after making those changes. I've accepted your suggestion and squashed the changes again. PTAL.

PS: nix-build worked for me locally.
