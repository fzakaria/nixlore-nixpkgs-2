From: "rayanpiro" <rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Wed, 05 Jul 2023 20:58:05 +0000
Message-ID: <236916.rc1253639969@nixpkgs.nixlore.dev>
In-Reply-To: <236916.rc1246568763@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.rc1246568763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1253639969
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub
> +    {
> +      owner = "dagger";
> +      repo = "dagger";
> +      rev = version;

Thank you so much, was fixed :+1:
