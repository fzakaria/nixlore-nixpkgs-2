From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: init at 0.8.3
Date: Wed, 14 Jul 2021 01:06:30 +0000
Message-ID: <130145.rc669207956@nixpkgs.nixlore.dev>
In-Reply-To: <130145.rc669198533@nixpkgs.nixlore.dev>
References: <130145@nixpkgs.nixlore.dev> <130145.rc669198533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130145#discussion_r669207956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ko/default.nix b/pkgs/development/tools/ko/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "ko";
> +  version = "0.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = pname;
> +    rev = "v${version}";
> +    leaveDotGit = true;

> This is required for running tests.

Can we patch the tests instead or just skip the ones relying on it?
