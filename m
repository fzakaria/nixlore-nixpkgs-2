From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 11 Apr 2022 09:12:10 +0000
Message-ID: <165484.rc847110727@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc836360912@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc836360912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r847110727
X-GitHub-Login: SuperSandro2000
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

Then please switch to the source release. We should bother because pythonPackages without any tests easily bitrot and break with dependency updates.
