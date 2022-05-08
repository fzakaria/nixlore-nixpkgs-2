From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Sun, 08 May 2022 23:22:40 +0000
Message-ID: <172032.rc867554975@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc867551798@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc867551798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r867554975
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -0,0 +1,147 @@
> [...]
> +      if [ -e "$path" ]; then
> +        args+=" --ignore \"$path\""
> +      else
> +        echo "Skipping non-existent test path '$path'"
> +      fi
> +    done
> +
> +    eval "python $args"

Yup, it was just leftover from experimentation
