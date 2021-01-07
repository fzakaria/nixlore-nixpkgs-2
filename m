From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Thu, 07 Jan 2021 18:03:05 +0000
Message-ID: <107182.rc553493494@nixpkgs.nixlore.dev>
In-Reply-To: <107182.rc553211478@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.rc553211478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r553493494
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/default.nix b/pkgs/development/libraries/bashup-events/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      }
> +      event on "test event" @2 neat curried
> +      echo event registered
> +      event emit "test event" runtime
> +      exit 1 # fail if emitting event didn't exit clean
> +      EOF
> +    '';
> +  common = { variant, version, branch, rev, hash, fake ? false, keep }: resholvePackage rec {

done in e586d3ff8bda9a21a9c05f4db30463f6240f4da9
