From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldeep: init at 1.0.9
Date: Sun, 03 Jan 2021 12:23:54 +0000
Message-ID: <108120.rc550998850@nixpkgs.nixlore.dev>
In-Reply-To: <108120.rc550800506@nixpkgs.nixlore.dev>
References: <108120@nixpkgs.nixlore.dev> <108120.rc550800506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108120#discussion_r550998850
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ldeep/default.nix b/pkgs/tools/security/ldeep/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildPythonApplication rec {
> +  pname = "ldeep";
> +  version = "1.0.9";
> +
> +  src = fetchPypi {
> +    inherit pname;
> +    inherit version;

Updated
