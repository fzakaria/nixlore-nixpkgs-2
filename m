From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: build manpages from xml
Date: Tue, 29 Sep 2020 06:55:31 +0000
Message-ID: <99018.c700491059@nixpkgs.nixlore.dev>
In-Reply-To: <99018@nixpkgs.nixlore.dev>
References: <99018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99018#issuecomment-700491059
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think my machine is powerful enough to run the `nixpkgs-review` for this change, given the sheer number of packages that depend on `dbus`. I confirmed the manpages were generated correctly and that simple binaries like `dbus-send`, `dbus-monitor`, and `dbus-uuidgen` work (I'm not sure how to use or test the others).

This is what staging-next is for. I would just ensure that the package you're affecting has the intended changes in it.
