From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246.6 -> 247
Date: Sun, 15 Nov 2020 10:34:53 +0000
Message-ID: <102355.c727548770@nixpkgs.nixlore.dev>
In-Reply-To: <102355@nixpkgs.nixlore.dev>
References: <102355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102355#issuecomment-727548770
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […]  all our udev rules of all our packages are compatible before we can merge this […]

I'd say that's a bit ambitions, if not unrealistic, as this is all manual testing - or is there a easy search pattern to spot these incompatibilities?

Before merging, we should do a much more thorough testing of all the GUI VM tests, to spot regressions (and it'd help to have a Hydra jobset for this, so more people can test), but "Unstable" is the right place to track some of these regressions in less-popular components.
