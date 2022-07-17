From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Sun, 17 Jul 2022 00:30:44 +0000
Message-ID: <181543.rc922752836@nixpkgs.nixlore.dev>
In-Reply-To: <181543.rc922615803@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev> <181543.rc922615803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#discussion_r922752836
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/conserver/default.nix b/pkgs/tools/misc/conserver/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "conserver";
> +    rev = "v${version}";
> +    sha256 = "sha256-LiCknqitBoa8E8rNMVgp1004CwkW8G4O5XGKe4NfZI8=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  doCheck = false;

Add my findings in https://github.com/NixOS/nixpkgs/pull/181543#issuecomment-1186350878

Add a comment about the doCheck as well
