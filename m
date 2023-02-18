From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-jwt: init at 1.3.1
Date: Sat, 18 Feb 2023 16:15:52 +0000
Message-ID: <216873.rc1111055700@nixpkgs.nixlore.dev>
In-Reply-To: <216873.rc1110524098@nixpkgs.nixlore.dev>
References: <216873@nixpkgs.nixlore.dev> <216873.rc1110524098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216873#discussion_r1111055700
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jwt/default.nix b/pkgs/development/python-modules/python-jwt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-N1J8yBVX/O+92cRp+q2gA2cFsd+C7JjUR9jo0VGoINg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cryptography
> +    freezegun
> +    pytest

Good call. I tried using pytestCheckHook but it threw usage errors. Instead of diving into it I just added them to nativeCheckInputs
