From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: default to qt514
Date: Wed, 16 Sep 2020 17:48:29 +0000
Message-ID: <98115.c693561314@nixpkgs.nixlore.dev>
In-Reply-To: <98115@nixpkgs.nixlore.dev>
References: <98115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98115#issuecomment-693561314
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FreeCAD is also broken for this reason.  It currently uses `libsForQt514`, but this breaks when using pyside2 built with Qt 5.15.  Upgrading to Qt 5.15 isn't straightforward either, because qtwebkit doesn't build.
