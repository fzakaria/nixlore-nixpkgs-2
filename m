From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3: 3.9 -> 3.10
Date: Sun, 29 May 2022 17:47:26 +0000
Message-ID: <174629.rc884304102@nixpkgs.nixlore.dev>
In-Reply-To: <174629.rc883171322@nixpkgs.nixlore.dev>
References: <174629@nixpkgs.nixlore.dev> <174629.rc883171322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174629#discussion_r884304102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -70,19 +70,19 @@ temporary shell session with a Python and a *precise* list of packages (plus
> [...]
>  interpreter's scope.
>  
> -To create a Python 3.8 session with `numpy` and `toolz` available, run:
> +To create a Python 3.9 session with `numpy` and `toolz` available, run:
>  
>  ```sh
> -$ nix-shell -p 'python38.withPackages(ps: with ps; [ numpy toolz ])'
> +$ nix-shell -p 'python39.withPackages(ps: with ps; [ numpy toolz ])'

OFC that would also be changed to only mention python 3. IMO we don't need to update half the documentation when updating the default python version.
