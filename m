From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Sat, 02 Apr 2022 20:44:45 +0000
Message-ID: <165484.rc841117636@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc836360912@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc836360912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r841117636
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "contexttimer";
> +  version = "0.3.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "35a1efd389af3f1ca509f33ff23e17d98b66c8fde5ba2a4eb8a8b7fa456598a5";
> +  };
> +

I added the pythonImportsCheck, but the pypi packages doesnt come with the test file, I don't think we should bother.
