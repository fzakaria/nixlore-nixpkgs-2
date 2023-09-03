From: "WickedSmoke" <WickedSmoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Sun, 03 Sep 2023 16:29:19 +0000
Message-ID: <181866.c1704347392@nixpkgs.nixlore.dev>
In-Reply-To: <181866@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#issuecomment-1704347392
X-GitHub-Login: WickedSmoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GLV submodule is a new backend which is the default on Linux that replaces Allegro.  This code is included in the source tarball so I recommend you use that rather than Git.  The dist/xu4.spec file for RPM has been updated and may be the best example of how your could package for your distribution.

It's still possible to use Allegro for display & audio, but the official builds use GLV & Faun so that's what I would recommend.
