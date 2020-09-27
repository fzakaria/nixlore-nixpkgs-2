From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Sun, 27 Sep 2020 17:58:28 +0000
Message-ID: <98767.rc495598222@nixpkgs.nixlore.dev>
In-Reply-To: <98767.patch.395154b214ef@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.patch.395154b214ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r495598222
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-deviation/default.nix b/pkgs/development/python-modules/dbus-deviation/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "023lkfvbrz3zv68p0qy0xk6r46d7nf4wifwqwmm3gn07d283rfyg";
> +  };
> +
> +  propagatedBuildInputs = [
> +    lxml
> +  ];
> +
> +  buildInputs = [

most likely native build inputs
