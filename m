From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 19:19:30 +0000
Message-ID: <191532.rc973619291@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973611810@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973611810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973619291
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-scopes/default.nix b/pkgs/development/python-modules/django-scopes/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "django-scopes";
> +  version = "1.2.0.post1";
> +
> +  src = fetchFromGitHub {
> +    owner = "raphaelm";
> +    repo = "django-scopes";
> +    rev = "0b93cdb6a8335cb02a8ea7296511358ba841d137";

The `1.2.0.post1` release (visible on PyPi), was not tagged.

I will open an issue upstream to ask them to tag it, and add a comment pointing to it.
