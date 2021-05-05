From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Wed, 05 May 2021 15:24:09 +0000
Message-ID: <104712.rc626667794@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc626616233@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc626616233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r626667794
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +      name = "${pname}-${version}";
> +
> +      paths = wordlistPackages;
> +
> +      dontUnpack = true;
> +
> +      propagatedBuildInputs = [ tree ];

Because `tree` is a "runtime" dependency of this package; See 7 lines below.
