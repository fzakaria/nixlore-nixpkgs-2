From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy-lookups-data: init at 1.0.3
Date: Tue, 11 Jul 2023 15:07:58 +0000
Message-ID: <242842.rc1259883503@nixpkgs.nixlore.dev>
In-Reply-To: <242842.rc1259875415@nixpkgs.nixlore.dev>
References: <242842@nixpkgs.nixlore.dev> <242842.rc1259875415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242842#discussion_r1259883503
X-GitHub-Login: jboynyc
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

Good point, I didn't check the output of `nix-init` closely enough.
