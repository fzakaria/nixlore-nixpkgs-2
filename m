From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriv: init at 1.2.0
Date: Fri, 03 Feb 2023 10:21:04 +0000
Message-ID: <212603.rc1095637114@nixpkgs.nixlore.dev>
In-Reply-To: <212603.rc1095382414@nixpkgs.nixlore.dev>
References: <212603@nixpkgs.nixlore.dev> <212603.rc1095382414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212603#discussion_r1095637114
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/scriv/default.nix b/pkgs/applications/version-management/scriv/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "1.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-u2HDD+pzFYpNGMKLu1eCHDCCRWg++w2Je9ReSnhWtHI=";
> +  };
> +
> +  propagatedBuildInputs = [

Yeah, will change for consistency with other packages :+1:
