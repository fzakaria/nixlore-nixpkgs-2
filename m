From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-2.gnome_mime_data: Move intltool to nativeBuildInputs
Date: Tue, 08 Sep 2020 20:08:04 +0000
Message-ID: <97436.c689108450@nixpkgs.nixlore.dev>
In-Reply-To: <97436@nixpkgs.nixlore.dev>
References: <97436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97436#issuecomment-689108450
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what's up with ofborg but this should at most rebuild two things, like these packages are up for removal anyways.

I'm all up for removing these, but right now they are being pulled in by `openjdk` which is a rather popular dependency.
