From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Giara init
Date: Sat, 31 Oct 2020 15:50:50 +0000
Message-ID: <99188.c719951869@nixpkgs.nixlore.dev>
In-Reply-To: <99188@nixpkgs.nixlore.dev>
References: <99188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99188#issuecomment-719951869
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar That installed giara, but it fails to launch:
```
Traceback (most recent call last):
  File "/nix/store/q9rx4800vvyl7rxls8sdnl9fvw809456-giara-0.2/bin/..giara-wrapped-wrapped", line 70, in <module>
    gi.require_version('Handy', '1')
  File "/nix/store/hi5fmb38iy9ykp33g4gqh1h1kc520q8j-python3.8-pygobject-3.36.1/lib/python3.8/site-packages/gi/__init__.py", line 132, in require_version
    raise ValueError('Namespace %s not available for ver
```
