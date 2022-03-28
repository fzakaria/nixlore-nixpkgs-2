From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 12:44:46 +0000
Message-ID: <165484.rc836388369@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc836359737@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc836359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836388369
X-GitHub-Login: AtilaSaraiva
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

Hello Sandro, thx for the review yet again! Yeah, I need to fix that, I'll do it as soon as I can.
