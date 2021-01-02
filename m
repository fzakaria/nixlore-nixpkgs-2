From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reflink: init at 0.2.1
Date: Sat, 02 Jan 2021 09:47:50 +0000
Message-ID: <108203.rc550864592@nixpkgs.nixlore.dev>
In-Reply-To: <108203.rc550859518@nixpkgs.nixlore.dev>
References: <108203@nixpkgs.nixlore.dev> <108203.rc550859518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108203#discussion_r550864592
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflink/default.nix b/pkgs/development/python-modules/reflink/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = [ cffi pytestrunner ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  # FIXME: These do not work, and I have been unable to figure out why.
> +  doCheck = false;
> +

Done
