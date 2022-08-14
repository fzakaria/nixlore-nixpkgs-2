From: "ChrisPattison" <ChrisPattison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stim: init at 1.9.0
Date: Sun, 14 Aug 2022 20:30:48 +0000
Message-ID: <186671.c1214443943@nixpkgs.nixlore.dev>
In-Reply-To: <186671@nixpkgs.nixlore.dev>
References: <186671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186671#issuecomment-1214443943
X-GitHub-Login: ChrisPattison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The disabled failing test is in an "extra" orchestration utility and uses multiprocess communication, tempfiles, etc. I'm not sure if that is supposed to work in the sandbox, and at any rate all the remaining tests of the main features pass.

As for the pymatching test dependency, it proved to be fairly troublesome to package on several fronts. I am hoping to package it next month and then enable the disabled tests here
