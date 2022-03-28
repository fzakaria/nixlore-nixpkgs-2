From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 12:12:10 +0000
Message-ID: <165484.rc836359737@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.fa6e7039b7c7@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.fa6e7039b7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836359737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = [ versioneer cython numpy ];
> +  propagatedBuildInputs = [ contexttimer ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/devitocodes/pyrevolve";
> +    description = "Python library to manage checkpointing for adjoints";
> +    license = licenses.epl10;

Missing maintainer
