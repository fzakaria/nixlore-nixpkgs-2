From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.gedit: Error loading plugin 'externaltools'
Date: Tue, 16 Nov 2021 14:08:34 +0000
Message-ID: <146239.c970309650@nixpkgs.nixlore.dev>
In-Reply-To: <146239@nixpkgs.nixlore.dev>
References: <146239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146239#issuecomment-970309650
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/1b2a061c87fd079f57a05c5390a42dcc777498f0 fixed the typelib path issue. The pygobject issue is more complicated. We either need to wrap gedit (easy but ugly). or patch the individual plug-ins with python path.
