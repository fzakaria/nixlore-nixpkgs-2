From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: the config environment.gnome3.excludePackages = [ 'pkgs.gnome3.geary ' ] can not work
Date: Sat, 12 Sep 2020 09:42:59 +0000
Message-ID: <97829.c691457357@nixpkgs.nixlore.dev>
In-Reply-To: <97829@nixpkgs.nixlore.dev>
References: <97829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97829#issuecomment-691457357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this is expected.

We have a [PR](
https://github.com/NixOS/nixpkgs/pull/86288) that will document this behaviour but it has not been merged yet:

https://github.com/NixOS/nixpkgs/blob/e70e481a54f4327d32a3ecf8c61f6bc96d9d5ac5/nixos/modules/services/x11/desktop-managers/gnome3.xml#L56-L61
