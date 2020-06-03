From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: fix a bunch of broken packages
Date: Wed, 03 Jun 2020 18:25:27 +0000
Message-ID: <89376.rc434768603@nixpkgs.nixlore.dev>
In-Reply-To: <89376.rc434412764@nixpkgs.nixlore.dev>
References: <89376@nixpkgs.nixlore.dev> <89376.rc434412764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89376#discussion_r434768603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flower/default.nix b/pkgs/development/python-modules/flower/default.nix
> @@ -1,22 +1,42 @@
> [...]
> +  propagatedBuildInputs = [
> +    Babel
> +    celery
> +    future
> +    importlib-metadata
> +    pytz
> +    tornado
> +    humanize

I forgot to sort, but it wasn't sorted before. I'm more concerned about the build failures than formatting :). doing small fixes on 10 different packages (and maintaining git practices) is a little painful
