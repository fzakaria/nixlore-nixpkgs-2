From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: 1.3.0 -> 1.4.0
Date: Sun, 17 Apr 2022 04:22:34 +0000
Message-ID: <169005.r943905077@nixpkgs.nixlore.dev>
In-Reply-To: <169005@nixpkgs.nixlore.dev>
References: <169005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169005#pullrequestreview-943905077
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! And thanks for introducing and maintaining the `SDL_audiolib`! :tada: 

Minor nit re:`rec`, and not sure this motivates changing `fetchurl` although offhand I don't know what problems doing that might cause (but it's so critical to so much of nixpkgs, idk maybe causes evaluation memory usage to spike because of references to source URL's, etc).  Perhaps should be pulled out and given some light independently?

If nothing else, please flag such changes much more clearly.  This was not expected as part of a minor package update :).
