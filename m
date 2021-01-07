From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohomekit: init at 0.2.60
Date: Thu, 07 Jan 2021 07:05:47 +0000
Message-ID: <108505.rc553144334@nixpkgs.nixlore.dev>
In-Reply-To: <108505.rc552902087@nixpkgs.nixlore.dev>
References: <108505@nixpkgs.nixlore.dev> <108505.rc552902087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108505#discussion_r553144334
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "Jc2k";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "03llk5i22hq163x568kz0qar5h0sda8f8cxbmgya6z2dcxv0a83p";
> +  };
> +
> +  format = "pyproject";
> +

@FRidh should we keep packages like this unconstrained and hope for upstream to fix them?
