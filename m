From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Wed, 07 Apr 2021 21:12:58 +0000
Message-ID: <116570.rc609072894@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc606299956@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc606299956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r609072894
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum-py/default.nix b/pkgs/development/python-modules/plum-py/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "plum-py";
> +  version = "0.4.0";
> +  disabled = !isPy3k;
> +
> +  src = fetchFromGitLab {
> +    owner = "dangass";
> +    repo = "plum";
> +    rev = "6a9ff863c0e9fa21f7b2230d25402155a5522e4b";

Thanks for filing that. My issue about the test failure is now two weeks old too. Should the lack of response hold up this PR?
