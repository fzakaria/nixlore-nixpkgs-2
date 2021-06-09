From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-re2: init at 0.1.20210601
Date: Wed, 09 Jun 2021 13:36:07 +0000
Message-ID: <99938.rc648308768@nixpkgs.nixlore.dev>
In-Reply-To: <99938.patch.7284464a8db4@nixpkgs.nixlore.dev>
References: <99938@nixpkgs.nixlore.dev> <99938.patch.7284464a8db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99938#discussion_r648308768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-re2/default.nix b/pkgs/development/python-modules/google-re2/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.1.20210601";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1f1ql95f97ss8i0rn1c37kgi0qrf1nq9b3q8xbq9x3gwg7xgzi71";
> +  };
> +
> +  buildInputs = [

This probably need to be propagatedBuildInputs.
