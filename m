From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwltool: init at 3.1.20210628163208
Date: Wed, 21 Jul 2021 23:34:30 +0000
Message-ID: <130903.rc674411644@nixpkgs.nixlore.dev>
In-Reply-To: <130903.patch.81e3df355a6e@nixpkgs.nixlore.dev>
References: <130903@nixpkgs.nixlore.dev> <130903.patch.81e3df355a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130903#discussion_r674411644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shellescape/default.nix b/pkgs/development/python-modules/shellescape/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "3.8.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "40b310b30479be771bf3ab28bd8d40753778488bd46ea0969ba0b35038c3ec26";
> +  };
> +
> +  doCheck = false; # no tests on PyPI

Can we fetch from github instead?
