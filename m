From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.3b -> 0.9.4
Date: Mon, 05 Oct 2020 07:03:47 +0000
Message-ID: <98381.c703441961@nixpkgs.nixlore.dev>
In-Reply-To: <98381@nixpkgs.nixlore.dev>
References: <98381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98381#issuecomment-703441961
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have squashed the changes together. Should be ready to merge now.

> Caveat: I did only fix the build on Linux, since I cannot test on macOS. Should we use `broken = lib.isDarwin` here?

I have just noticed that this package has `platforms = stdenv.lib.platforms.linux`, so this should not be an issue right now.
