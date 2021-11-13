From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Sat, 13 Nov 2021 00:17:42 +0000
Message-ID: <145528.rc748651254@nixpkgs.nixlore.dev>
In-Reply-To: <145528@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r748651254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
> @@ -1,19 +1,64 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "317744342c755319907c773cc87c3a30adaa3a41b0d34c0ce02d9d1904922dce";
> +  meta = with lib; {
> +    description = "Shell combinators";
> +    homepage = "https://github.com/tomerfiliba/plumbum";
> +    license = licenses.mit;
> +    maintainers = [ ];

The contributing guide wants us to set this.
