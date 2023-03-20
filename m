From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dir2opus: delete
Date: Mon, 20 Mar 2023 00:25:09 +0000
Message-ID: <222098.c1475453895@nixpkgs.nixlore.dev>
In-Reply-To: <222098@nixpkgs.nixlore.dev>
References: <222098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222098#issuecomment-1475453895
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be possible, but not as simple as changing src, since dir2opus is a python2 program that imports mutagen, and our version of mutagen does not support python2. We could probably add an older mutagen to python2-packages…
I've noticed that dir2ogg has moved on to python3: https://github.com/julian-klode/dir2ogg/
