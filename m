From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 16:19:58 +0000
Message-ID: <99956.c705678211@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705678211
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our qgis version (3.10, LTS) is compatible with 5.15, however, it also *requires* qtwebkit, and qtwebkit on 5.15 fails to build according to 01bcfd3579219d60e5d07df309a000f96b2b658b.
Using Qt 5.14 should solve the issue. It requires an override like for qutebrowser.
