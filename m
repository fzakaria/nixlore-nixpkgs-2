From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.11 -> 1.1.13
Date: Sat, 06 Jun 2020 18:37:15 +0000
Message-ID: <89680.rc436290595@nixpkgs.nixlore.dev>
In-Reply-To: <89680.patch.7fb84ea2f663@nixpkgs.nixlore.dev>
References: <89680@nixpkgs.nixlore.dev> <89680.patch.7fb84ea2f663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89680#discussion_r436290595
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borg/default.nix b/pkgs/tools/backup/borg/default.nix
> @@ -67,5 +67,8 @@ python3.pkgs.buildPythonApplication rec {
>      license = licenses.bsd3;
>      platforms = platforms.unix; # Darwin and FreeBSD mentioned on homepage
>      maintainers = with maintainers; [ flokli dotlambda globin ];
> +
> +    # 1.1.12 is broken on Python 3.8 (https://github.com/borgbackup/borg/issues/5214)

Should we wait till tomorrow for 1.1.13? https://github.com/borgbackup/borg/issues/5214#issuecomment-640077775
