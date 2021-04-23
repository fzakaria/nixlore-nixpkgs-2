From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallgen: init at unstable-2021-02-21
Date: Fri, 23 Apr 2021 18:57:39 +0000
Message-ID: <120340.c825857160@nixpkgs.nixlore.dev>
In-Reply-To: <120340@nixpkgs.nixlore.dev>
References: <120340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120340#issuecomment-825857160
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package itself builds fine, but I am getting following error after installing:
```console
$ wallgen
Traceback (most recent call last):
  File "/nix/store/nq1aa9a5ql0zahgfdkx435na3vnglz0q-wallgen-unstable-2021-02-21/bin/.wallgen-wrapped", line 6, in <module>
    from wallgen import cli
ModuleNotFoundError: No module named 'wallgen'
```
I will have to investigate if this issue comes from upstream, persists on other configurations/distributions, and possibly write a patch.

For now I would think it's good to draft the PR.

Somebody more experienced than me with packaging Python for Nix might want to take a look at the [official installation instructions.](https://github.com/SubhrajitPrusty/wallgen#installation)
