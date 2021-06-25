From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrddin: init at 0.3.1
Date: Fri, 25 Jun 2021 15:31:13 +0000
Message-ID: <128113.rc658853970@nixpkgs.nixlore.dev>
In-Reply-To: <128113.rc658848144@nixpkgs.nixlore.dev>
References: <128113@nixpkgs.nixlore.dev> <128113.rc658848144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128113#discussion_r658853970
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/myrddin/default.nix b/pkgs/development/compilers/myrddin/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    done
> +  '';
> +
> +  checkPhase = ''
> +    make check
> +  '';
> +
> +  doCheck = true;

it doesn't seem to be the default, checkPhase doesn't run unless I put that line
