From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix compiling and linking the php plugin in uwsgi
Date: Mon, 21 Dec 2020 23:04:36 +0000
Message-ID: <97536.c749245424@nixpkgs.nixlore.dev>
In-Reply-To: <97536@nixpkgs.nixlore.dev>
References: <97536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97536#issuecomment-749245424
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caching won't prevent evaluation errors.

@gdamjan: anything with that package will fail, e.g.
```
$ nix-build -A uwsgi
error: attempt to call something which is not a function but a string, at /home/admin/nix/nixpkgs-x/pkgs/servers/uwsgi/default.nix:97:29
```
