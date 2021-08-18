From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: init at 4.9.0
Date: Wed, 18 Aug 2021 22:47:39 +0000
Message-ID: <134627.rc691654748@nixpkgs.nixlore.dev>
In-Reply-To: <134627.rc691619533@nixpkgs.nixlore.dev>
References: <134627@nixpkgs.nixlore.dev> <134627.rc691619533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134627#discussion_r691654748
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "osquery";
> +  version = "4.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "facebook";
> +    repo = pname;
> +    rev = version;
> +    fetchSubmodules = true;

I spent some time attempting this, I feel like the reason this package was removed in the first place is it kept breaking when the dependencies changed. I can maybe try again, but do not know that much about cmake. Perhaps it is easier than i think.
