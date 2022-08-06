From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Sat, 06 Aug 2022 03:15:15 +0000
Message-ID: <185090.rc939473380@nixpkgs.nixlore.dev>
In-Reply-To: <185090.patch.5094590ad5d9@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev> <185090.patch.5094590ad5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#discussion_r939473380
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-basicauth/default.nix b/pkgs/development/python-modules/flask-basicauth/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "jpvanhal";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-han0OjMI1XmuWKHGVpk+xZB+/+cpV1I+659zOG3hcPY=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

For future maintenance, do you mind adding a quick comment why the patch is necessary, when it may be removed?
