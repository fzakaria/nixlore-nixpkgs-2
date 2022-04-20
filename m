From: "ReplayCoding" <ReplayCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome web (epiphany) on gtk4 from source build fails
Date: Wed, 20 Apr 2022 01:49:36 +0000
Message-ID: <169339.c1103358733@nixpkgs.nixlore.dev>
In-Reply-To: <169339@nixpkgs.nixlore.dev>
References: <169339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169339#issuecomment-1103358733
X-GitHub-Login: ReplayCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is depending on an unreleased version of https://gitlab.gnome.org/GNOME/gcr. You could try changing the gcr package to point to master instead of the release.
