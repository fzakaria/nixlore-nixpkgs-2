From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Fri, 26 Mar 2021 21:00:25 +0000
Message-ID: <116570.rc602583599@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc599225248@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc599225248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r602583599
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum_py/default.nix b/pkgs/development/python-modules/plum_py/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "dangass";
> +    repo = "plum";
> +    rev = "6a9ff863c0e9fa21f7b2230d25402155a5522e4b";
> +    sha256 = "1iv62yb704c61b0dvsmyp3j6xpbmay532g9ny4pw4zbg3l69vd5j";
> +  };
> +
> +  patchPhase = ''

Assuming that the tests express the intent of the code, then fixing it is certainly better than just disabling the tests and leaving the code broken, right? (For all I know, it might even be a Nix-specific change to Python that's breaking them.)

I can understand not wanting this sort of thing in nixpkgs, and ideally it would be fixed upstream, but I haven't heard anything on the issue I filed yet.
