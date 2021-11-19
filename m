From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ueforth: init
Date: Fri, 19 Nov 2021 16:04:55 +0000
Message-ID: <146235.c974200160@nixpkgs.nixlore.dev>
In-Reply-To: <146235@nixpkgs.nixlore.dev>
References: <146235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146235#issuecomment-974200160
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, just a general comment, it seems like you need the git hash for the build, which is probably why you tagged me on this, because I was looking for a way to handle this previously.  How I wound up handling it was to keep around the githash and the version, and just manually ensure they stay in sync.  It's not an ideal solution.  You can reference [the KataGo package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/katago/default.nix) for how I set that up.
