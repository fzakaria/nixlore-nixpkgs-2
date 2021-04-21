From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlybird: init at 1.25.0
Date: Wed, 21 Apr 2021 00:46:01 +0000
Message-ID: <119994.rc617126452@nixpkgs.nixlore.dev>
In-Reply-To: <119994.patch.9e5f85137b2b@nixpkgs.nixlore.dev>
References: <119994@nixpkgs.nixlore.dev> <119994.patch.9e5f85137b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119994#discussion_r617126452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/earlybird/default.nix b/pkgs/tools/security/earlybird/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "earlybird";
> +  version = "1.25.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "americanexpress";
> +    repo = "earlybird";
> +    # According to the GitHub repo, the latest version is 1.25.0, but they
> +    # tagged it as "refs/heads/main-2"...

Looks like a mirror from some internal repo.
