From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pm2: init at 4.5.0
Date: Thu, 08 Oct 2020 17:18:05 +0000
Message-ID: <99992.rc501884083@nixpkgs.nixlore.dev>
In-Reply-To: <99992.rc501403057@nixpkgs.nixlore.dev>
References: <99992@nixpkgs.nixlore.dev> <99992.rc501403057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99992#discussion_r501884083
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -372,37 +372,8 @@ let
> [...]
> -      })
> -      else if builtins.isFunction ff then {
> -        overrideNodeAttrs = newArgs: makeOverridableNodePackage f (overrideWith newArgs);
> -        __functor = self: ff;
> -      }
> -      else ff;
> -
> -

Thanks. I just rebased this PR with #100015 included, so this diff is now gone.
