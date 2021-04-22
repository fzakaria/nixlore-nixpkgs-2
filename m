From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Thu, 22 Apr 2021 19:36:42 +0000
Message-ID: <119285.rc618686396@nixpkgs.nixlore.dev>
In-Reply-To: <119285.patch.78bdfddde198@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev> <119285.patch.78bdfddde198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#discussion_r618686396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +let
> +  pname = "signald";
> +
> +  version = "0.13.1";
> +
> +  # This package uses the .git directory
> +  src = fetchgit {

Can this use fetchFromGitLab?
