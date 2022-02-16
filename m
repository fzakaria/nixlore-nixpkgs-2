From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current GNOME ISO exceeds Hydra output limit on Hydra
Date: Wed, 16 Feb 2022 03:22:38 +0000
Message-ID: <159612.c1041056252@nixpkgs.nixlore.dev>
In-Reply-To: <159612@nixpkgs.nixlore.dev>
References: <159612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159612#issuecomment-1041056252
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

webkitgtk has `separateDebugInfo = stdenv.isLinux`. I don’t know exactly what needs to be preserved for separate debug info to work, but I do know that Debian also uses separate debug info, and its webkitgtk libraries are much smaller than ours, and cannot be further reduced by `strip`.
