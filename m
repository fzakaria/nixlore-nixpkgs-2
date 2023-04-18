From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: 2.44.1 -> 2.49.0
Date: Tue, 18 Apr 2023 07:17:18 +0000
Message-ID: <226727.rc1169598473@nixpkgs.nixlore.dev>
In-Reply-To: <226727.rc1169364052@nixpkgs.nixlore.dev>
References: <226727@nixpkgs.nixlore.dev> <226727.rc1169364052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226727#discussion_r1169598473
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildPythonPackage rec {
> +  version = "2.0.0";
> +  pname = "azure-mgmt-appcontainers";
> +  disabled = isPy27;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "";

Good catch, thank you
