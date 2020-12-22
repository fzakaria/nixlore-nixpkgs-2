From: "rihardsk" <rihardsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running a docker image built with nix gives "exec user process caused: no such file or directory"
Date: Tue, 22 Dec 2020 09:58:21 +0000
Message-ID: <99760.c749456887@nixpkgs.nixlore.dev>
In-Reply-To: <99760@nixpkgs.nixlore.dev>
References: <99760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99760#issuecomment-749456887
X-GitHub-Login: rihardsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked that this is still an issue on the latest unstable channel.

It seems like using a base image with `dockerTools.buildImage` should be a super common thing to do, so it's strange that a repro is this easy. Any insight into this or suggestions for workarounds would be very appreciated.
