From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.crownstone-cloud: init at 1.4.5, python3Packages.crownstone-uart: init at 2.1.0
Date: Sun, 10 Oct 2021 20:16:03 +0000
Message-ID: <140291.rc725692191@nixpkgs.nixlore.dev>
In-Reply-To: <140291.rc720749172@nixpkgs.nixlore.dev>
References: <140291@nixpkgs.nixlore.dev> <140291.rc720749172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140291#discussion_r725692191
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crownstone-sse/default.nix b/pkgs/development/python-modules/crownstone-sse/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "0rrr92j8pi5annrfa22k1hggsyyacl9asi9i8yrj4jqdjvwjn2gc";
> +  };
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +    asynctest
> +    certifi
> +    codecov

I can patch it out.
