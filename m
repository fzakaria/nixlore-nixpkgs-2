From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Wed, 01 Dec 2021 21:19:14 +0000
Message-ID: <148197.c984063924@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-984063924
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a proper symlink "forest", we could already improve the situation in an opt-in fashion, with a "compatibility" package. The defaults stay the same, but if you need a reduced set, you can disable whatever adds this package to the firmware list, and add the reduced sets.

With *additional out of scope work*, it could even be possible to match patterns at build time and hand-pick firmwares out of the package for even more space savings.
