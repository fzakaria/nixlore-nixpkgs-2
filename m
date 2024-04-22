From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel null pointer deference during nixos-rebuild
Date: Mon, 22 Apr 2024 20:49:23 +0000
Message-ID: <100006.c2070928139@nixpkgs.nixlore.dev>
In-Reply-To: <100006@nixpkgs.nixlore.dev>
References: <100006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100006#issuecomment-2070928139
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Triaging)

I'm tentatively closing this, assuming this is likely not an issue anymore. I don't see other people experiencing the issue, and all the changes since kernel `5.4.67` and all the changes in Nixpkgs since late 2020 makes me believe it's more likely to not be an issue than it still being an issue.

Though, @musteresel, do feel free to re-open if this is still an issue. If you can, add any details that can help others reproduce the issue.

To anyone else: please open a new issue. It is unlikely the same symptoms from a kernel `BUG` is related to this one, unless you are running under the same exact circumstances.
