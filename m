From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-httpauth: 4.4.0 -> 4.5.0
Date: Mon, 08 Nov 2021 12:36:31 +0000
Message-ID: <145054.rc744682937@nixpkgs.nixlore.dev>
In-Reply-To: <145054.patch.548d58d7a0f2@nixpkgs.nixlore.dev>
References: <145054@nixpkgs.nixlore.dev> <145054.patch.548d58d7a0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145054#discussion_r744682937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-httpauth/default.nix b/pkgs/development/python-modules/flask-httpauth/default.nix
> @@ -1,16 +1,19 @@
> [...]
> -    inherit pname version;
> -    sha256 = "0fl1if91hg2c92b6sic7h2vhxxvb06ri7wflmwp0pfiwbaisgamw";
> +    pname = "Flask-HTTPAuth";
> +    version = version;
> +    sha256 = "0ada63rkcvwkakjyx4ay98fjzwx5h55br12ys40ghkc5lbyl0l1r";
>    };
>  
> +  checkInputs = [ pytest ];

Please use pytestCheckHook,
