From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Sat, 16 Jul 2022 19:20:48 +0000
Message-ID: <181543.rc922712541@nixpkgs.nixlore.dev>
In-Reply-To: <181543.rc922615803@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev> <181543.rc922615803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#discussion_r922712541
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

Good question: Ill dig into what happened on the tests, I actually suspect it might be due to the default build options pointed out in: https://github.com/NixOS/nixpkgs/pull/181543#pullrequestreview-1039686214
