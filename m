From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa-demos: 8.4.0 -> 8.5.0
Date: Mon, 11 Jul 2022 22:02:14 +0000
Message-ID: <181090.c1180912993@nixpkgs.nixlore.dev>
In-Reply-To: <181090@nixpkgs.nixlore.dev>
References: <181090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181090#issuecomment-1180912993
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Opened https://gitlab.freedesktop.org/mesa/demos/-/merge_requests/83 with a patch.

I've imported that patch in nixpkgs for now -- regardless of how upstream wants this to be fixed, the current behavior seems fairly obviously broken (the final "/" problem). Thanks for looking into it.

I had originally classified these demos as "expected to not work" since I've found other demos that just didn't have their data files installed at all (e.g. `bin/mandelbrot` needs some shaders that aren't there at all) but that was a mistake on my part.
