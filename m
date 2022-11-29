From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.1.2 -> 2.2.0
Date: Tue, 29 Nov 2022 05:11:23 +0000
Message-ID: <203547.c1330085910@nixpkgs.nixlore.dev>
In-Reply-To: <203547@nixpkgs.nixlore.dev>
References: <203547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203547#issuecomment-1330085910
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can also confirm that the build fails for aarch64-linux (tested on the Pinebook Pro)

Hmmm, I'm assuming that v2.1.2 compiles alright on aarch64-linux? I might want to figure out what's causing that issue.

Wouldn't have caught it on my own because borg skips building derivations of packages marked as unfree like this
