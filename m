From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.fetchPypi: deprecate in favor of top-level fetchPypi
Date: Thu, 25 May 2023 19:00:39 +0000
Message-ID: <234043.rc1205903336@nixpkgs.nixlore.dev>
In-Reply-To: <234043.patch.ffbf6f27c97c@nixpkgs.nixlore.dev>
References: <234043@nixpkgs.nixlore.dev> <234043.patch.ffbf6f27c97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234043#discussion_r1205903336
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -104,6 +104,7 @@ mapAliases ({
>    face_recognition_models = face-recognition-models; # added 2022-10-15
>    fake_factory = throw "fake_factory has been removed because it is unused and deprecated by upstream since 2016."; # added 2022-05-30
>    faulthandler = throw "faulthandler is built into ${python.executable}"; # added 2021-07-12
> +  inherit fetchPypi;

I would actually prefer a deprecation notice here. Maybe that's too unfriendly?
