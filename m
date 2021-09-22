From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wsgiprox: init at 1.5.2
Date: Wed, 22 Sep 2021 18:11:19 +0000
Message-ID: <138929.rc714192962@nixpkgs.nixlore.dev>
In-Reply-To: <138929.rc713890600@nixpkgs.nixlore.dev>
References: <138929@nixpkgs.nixlore.dev> <138929.rc713890600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138929#discussion_r714192962
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgiprox/default.nix b/pkgs/development/python-modules/wsgiprox/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "wsgiprox";
> +  version = "1.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "webrecorder";
> +    repo = "wsgiprox";
> +    rev = "004870a87959e68ff28ff4362e4f0df28ec22030"; # Repo has no git tags

Thanks for creating the issue. I updated the comment.
