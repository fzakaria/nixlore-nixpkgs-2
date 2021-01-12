From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.2.0 -> 1.2.1
Date: Tue, 12 Jan 2021 01:59:08 +0000
Message-ID: <109069.rc555461918@nixpkgs.nixlore.dev>
In-Reply-To: <109069.patch.90438281efbb@nixpkgs.nixlore.dev>
References: <109069@nixpkgs.nixlore.dev> <109069.patch.90438281efbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109069#discussion_r555461918
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/default.nix b/pkgs/development/interpreters/bats/default.nix
> @@ -2,20 +2,15 @@
> [...]
> +    hash = "sha256-grB/rJaDU0fuw4Hm3/9nI2px8KZnSWqRjTJPd7Mmb7s=";
>    };
>  
>    patchPhase = ''
>      patchShebangs ./install.sh
> -
> -    substituteInPlace ./libexec/bats-core/bats \
> -        --replace 'type -p greadlink readlink' 'type -p ${coreutils}/bin/readlink'

I think this was obsoleted by https://github.com/bats-core/bats-core/pull/217
