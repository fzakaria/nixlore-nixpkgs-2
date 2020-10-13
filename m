From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python{2,3}Package.apprise: fix missing dependencies
Date: Tue, 13 Oct 2020 23:50:51 +0000
Message-ID: <100446.rc504321726@nixpkgs.nixlore.dev>
In-Reply-To: <100446.rc504317432@nixpkgs.nixlore.dev>
References: <100446@nixpkgs.nixlore.dev> <100446.rc504317432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100446#discussion_r504321726
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gntp/default.nix b/pkgs/development/python-modules/gntp/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "gntp";
> +  version = "1.0.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1q6scs8lp84v0aph6b5c9jhv51rhq2vmzpdd38db92ybkq0g597l";
> +  };
> +

Indeed there are no testcase for this package. Thank you for taking the time to explain `pythonImportCheck`. Tell me if that's good enough
