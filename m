From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openttd: add some missing dependencies
Date: Tue, 08 Aug 2023 02:53:09 +0000
Message-ID: <247671.c1668830895@nixpkgs.nixlore.dev>
In-Reply-To: <247671@nixpkgs.nixlore.dev>
References: <247671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247671#issuecomment-1668830895
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz sorry I thought I had my master branch up to date ( or it was extremely bad timing)

cmake complains about harfbuzz, it's part of the icu dependency. lzo support isn't really needed as it's for very old game versions (< v0.3), Documentation doesn't mention Allegro, so I'm somewhat unsure what it's for, and I suspect it's been replaced with SDL, I also have no idea about the other ones you added, I didn't see any complains from cmake here, maybe I'll have a look over it again, but maybe it's a red herring after adding pkg-config, since cmake has it's own detection system.

https://github.com/JGRennison/Upstream-OpenTTD/blob/master/COMPILING.md
