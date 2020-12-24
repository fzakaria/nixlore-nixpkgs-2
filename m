From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-minimock: init at 3.0.8
Date: Thu, 24 Dec 2020 20:27:18 +0000
Message-ID: <107509.rc548744415@nixpkgs.nixlore.dev>
In-Reply-To: <107509.patch.5fba017cccb6@nixpkgs.nixlore.dev>
References: <107509@nixpkgs.nixlore.dev> <107509.patch.5fba017cccb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107509#discussion_r548744415
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-minimock/default.nix b/pkgs/development/tools/go-minimock/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "minimock";
> +    rev = "v${version}";
> +    sha256 = "0r0krbwvx5w1z0yv2qqi92irbsfhkvwvaigy350cvcz9gmcppj4h";
> +  };
> +
> +  vendorSha256 = "1macwm6hybjinwnx62v146yxydcn5k5r587nxwkf4ffy76s2m3jc";
> +
> +  doCheck = false;

A comment as to why tests are disabled would be nice.
