From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: init at 0.2.0
Date: Sun, 26 Dec 2021 09:06:33 +0000
Message-ID: <152042.rc775214617@nixpkgs.nixlore.dev>
In-Reply-To: <152042.patch.43c99df307d1@nixpkgs.nixlore.dev>
References: <152042@nixpkgs.nixlore.dev> <152042.patch.43c99df307d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152042#discussion_r775214617
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age-plugin-yubikey/default.nix b/pkgs/tools/security/age-plugin-yubikey/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "str4d";
> +    repo = pname;
> +    rev = "51910edfab4006a068864602469ff7db3766bfbe"; # no tag for this release
> +    sha256 = "sha256-KdxghSvkIsxqADzIZL8aSw8azYvcPF0mpw78uEWG2rs=";
> +  };
> +
> +  cargoSha256 = "sha256-vtHz3ILzGMUinmG6RlicaUGZCC0WIgLA+PfsuRlD/2c=";

```suggestion
  cargoSha256 = "sha256-OCbVLSmGx51pJ/EPgPfOyVrYWdloNEbexDV1zMsmEJc=";
```
