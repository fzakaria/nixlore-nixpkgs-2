From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.timecop: init at 0.5.0dev
Date: Thu, 14 Oct 2021 04:08:59 +0000
Message-ID: <141524.rc728619759@nixpkgs.nixlore.dev>
In-Reply-To: <141524.rc728255447@nixpkgs.nixlore.dev>
References: <141524@nixpkgs.nixlore.dev> <141524.rc728255447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141524#discussion_r728619759
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timecop/default.nix b/pkgs/development/python-modules/timecop/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0zbi58sw2yp1qchzfhyi7bsrwxajiypphg65fir98kvj03g011wd";
> +  };
> +
> +  # test_epoch fails, see https://github.com/bluekelp/pytimecop/issues/4
> +  doCheck = false;

@r-burns thanks for the suggestion, good catch! :+1:
