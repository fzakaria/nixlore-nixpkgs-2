From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python develop mode broken
Date: Tue, 24 Aug 2021 08:10:42 +0000
Message-ID: <110862.c904421427@nixpkgs.nixlore.dev>
In-Reply-To: <110862@nixpkgs.nixlore.dev>
References: <110862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110862#issuecomment-904421427
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if __name__ == "__main__":
> 
>     from setuptools import setup, find_packages
> 
>     setup(
>         packages = find_packages(),
>         name = "foobar",
>         version = "0.0.0",
>         author = "John Doe",
>         description = "Minimal Python project",
>     )

I tested with exactly the same fixture and it looks like it's fixed now. No need for any workaround for having `python - c "import foobar"` succeed after `nix-shell`. I am using `nix-shell (Nix) 2.4pre20210707_02dd6bb`.
