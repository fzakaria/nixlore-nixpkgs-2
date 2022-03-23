From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anyconfig: init at 0.12.0
Date: Wed, 23 Mar 2022 02:12:31 +0000
Message-ID: <165283.rc832776946@nixpkgs.nixlore.dev>
In-Reply-To: <165283.patch.151e1ba03e34@nixpkgs.nixlore.dev>
References: <165283@nixpkgs.nixlore.dev> <165283.patch.151e1ba03e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165283#discussion_r832776946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyconfig/default.nix b/pkgs/development/python-modules/anyconfig/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-MJHXZ1dAaG+t6FdVU38qfGzO+oZZxbtWF04C3tdLltU=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +  ];
> +

Missing imports check and test execution.
