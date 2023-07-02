From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Sun, 02 Jul 2023 21:51:27 +0000
Message-ID: <240433.c1616843757@nixpkgs.nixlore.dev>
In-Reply-To: <240433@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#issuecomment-1616843757
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a fix for the IFD. I split the version detection:
* During the bootstrap it probes the path.
* For the final stdenv build, it gets the version from `release_version`.

It’s still building, but I feel pretty confident it’s okay if it’s gotten this far so far.
