From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-dav: 0.20.0 -> 0.30.6
Date: Thu, 03 Dec 2020 08:49:58 +0000
Message-ID: <105519.rc534946537@nixpkgs.nixlore.dev>
In-Reply-To: <105519.patch.5fb387e91f22@nixpkgs.nixlore.dev>
References: <105519@nixpkgs.nixlore.dev> <105519.patch.5fb387e91f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105519#discussion_r534946537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.etebase.com/";
> +    description = "A Python client library for Etebase";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ _3699n ];
> +  };
> +

You left the extra whitespace in.
