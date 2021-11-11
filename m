From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Thu, 11 Nov 2021 19:07:32 +0000
Message-ID: <145528.rc747750203@nixpkgs.nixlore.dev>
In-Reply-To: <145528@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r747750203
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "mtkennerly";
> +    repo = "dunamai";
> +    rev = "v${version}";
> +    sha256 = "sha256-ocPkklKJTIT9YizQ4HwDv/r+9G+/XPxMYAgf9DuzDto=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

Perhaps https://github.com/mtkennerly/dunamai/pull/35 gets merged quickly then we could move to `poetry-core`.
