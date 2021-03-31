From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiodiscover: init at 1.3.2
Date: Wed, 31 Mar 2021 23:54:51 +0000
Message-ID: <118176.rc605292397@nixpkgs.nixlore.dev>
In-Reply-To: <118176.patch.61f566d45b1a@nixpkgs.nixlore.dev>
References: <118176@nixpkgs.nixlore.dev> <118176.patch.61f566d45b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118176#discussion_r605292397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-raises/default.nix b/pkgs/development/python-modules/pytest-raises/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "Lemmons";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0gbb4kml2qv7flp66i73mgb4qihdaybb6c96b5dw3mhydhymcsy2";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pytest

Please don't propagate pytest. This makes overriding its version downstream way easier.
