From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: init at 0.19.0
Date: Fri, 03 Feb 2023 05:59:40 +0000
Message-ID: <212049.rc1095384617@nixpkgs.nixlore.dev>
In-Reply-To: <212049.patch.cb28b010b1a3@nixpkgs.nixlore.dev>
References: <212049@nixpkgs.nixlore.dev> <212049.patch.cb28b010b1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212049#discussion_r1095384617
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "4544bb67849c1ef1bbf7823759d433a773959e5b77a8fd06d01fef6d060f2ac5";
> +  };
> +
> +  nativeBuildInputs = [
> +    typing-extensions

Should't it be a `propagatedBuildInputs`
