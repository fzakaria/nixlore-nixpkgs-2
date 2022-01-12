From: "Creator54" <Creator54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.grapheme: init at 0.6.0
Date: Wed, 12 Jan 2022 15:55:53 +0000
Message-ID: <154570.rc783210523@nixpkgs.nixlore.dev>
In-Reply-To: <154570.rc782356450@nixpkgs.nixlore.dev>
References: <154570@nixpkgs.nixlore.dev> <154570.rc782356450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154570#discussion_r783210523
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grapheme/default.nix b/pkgs/development/python-modules/grapheme/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.6.0";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jiwc3w05c8kh22s3zk7a8km8na3plqc5zimb2qcyxxy3grbkhj4";
> +  };

added ``pythonImportsCheck = [ "grapheme" ];`` as v0.6.0 is only released on pypi.
