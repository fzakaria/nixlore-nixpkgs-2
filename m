From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.papermill: add missing dependencies
Date: Fri, 26 Jun 2020 08:47:26 +0000
Message-ID: <91481.rc446052956@nixpkgs.nixlore.dev>
In-Reply-To: <91481.rc445917502@nixpkgs.nixlore.dev>
References: <91481@nixpkgs.nixlore.dev> <91481.rc445917502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91481#discussion_r446052956
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1id6m2dllkjpbv2w0yazxhlkhdd9cac6lxv9csf053il9wq322lk";
> +  };
> +
> +  buildInputs = [ pytest xmltodict nbconvert ipywidgets ];

Fixed. Thanks for spotting it.
