From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave: the build without gui has a desktop icon that doesn't work
Date: Fri, 04 Jun 2021 20:01:58 +0000
Message-ID: <123959.c854969806@nixpkgs.nixlore.dev>
In-Reply-To: <123959@nixpkgs.nixlore.dev>
References: <123959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123959#issuecomment-854969806
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've updated to 21.05 and the octaveFull derivation now works. Or have all the needed dependencies, not sure.

About the desktop icon, I've thought about it a bit, and I agree it would make more sense for upstream to build a desktop icon with the above change if it's missing the `--with-qt=5` configure flag.
