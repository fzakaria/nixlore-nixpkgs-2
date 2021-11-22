From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-21.05` seems to have advanced without expected store paths in the cache
Date: Mon, 22 Nov 2021 15:45:23 +0000
Message-ID: <146719.c975658334@nixpkgs.nixlore.dev>
In-Reply-To: <146719@nixpkgs.nixlore.dev>
References: <146719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146719#issuecomment-975658334
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should all be there.  (for about two days, I think)  As mentioned on matrix, I cancelled some "superfluous" rebuilds and didn't realize that on the next evaluation the `tested` job might succeed due to hashes being changed.  So it happened even though around 9k builds were missing.

As for possible extending of the channel-blocker set, I think that would be for another thread.
