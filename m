From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy-lookups-data: init at 1.0.3
Date: Tue, 11 Jul 2023 15:02:04 +0000
Message-ID: <242842.rc1259875415@nixpkgs.nixlore.dev>
In-Reply-To: <242842.patch.4528a489dfbb@nixpkgs.nixlore.dev>
References: <242842@nixpkgs.nixlore.dev> <242842.patch.4528a489dfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242842#discussion_r1259875415
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/lookups-data.nix b/pkgs/development/python-modules/spacy/lookups-data.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchPypi {
> +    pname = "spacy_lookups_data";
> +    inherit version;
> +    hash = "sha256-q2hlVI+4ZtR5CQ4xEIp+Je0ZKhH8sJiW5xFjKM3FK+E=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools

Is `setuptools` required for runtime?
I mean, in most cases, it is only needed at build time.
