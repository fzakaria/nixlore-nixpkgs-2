From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script breaks bind mounted files
Date: Sat, 09 Dec 2023 05:14:17 +0000
Message-ID: <247065.c1848238357@nixpkgs.nixlore.dev>
In-Reply-To: <247065@nixpkgs.nixlore.dev>
References: <247065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247065#issuecomment-1848238357
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had some time to work on this, and my first 2 ideas didn't go anywhere, but mounting the host's `/etc` elsewhere in the container, and symlinking things to it, seems to work great. Should have a PR soon, fixing this and a few other things.
