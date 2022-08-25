From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ib-tws, ib-controller: remove deprecated packages
Date: Thu, 25 Aug 2022 12:00:31 +0000
Message-ID: <178492.c1227163949@nixpkgs.nixlore.dev>
In-Reply-To: <178492@nixpkgs.nixlore.dev>
References: <178492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178492#issuecomment-1227163949
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True but I am not sure what would be the best way to ping them, I am afraid big corporations like this one don't care and will just direct you to `tws-latest-standalone-linux-x64.sh` saying you are supposed to install the most recent version only.
Let's try pinging @lukasz74nj here as he may be the person packaging the TWS (judging from /home/lukasz in i4jparams.conf) and may be of a bigger help than a support department in India.

What we'd need is a version history with a couple of previous versions, as well as a stable URL to those versions. Nothing else.
Our goal is the same as theirs: we want to have the most up-to-date software installed, but without having to manually download and install it or rely on some kind of auto-updating install4j script, as such auto-updating software has been found to be insecure many times in the past (Adobe, Zoom) and it is often difficult to get it working in a more specific environment.
