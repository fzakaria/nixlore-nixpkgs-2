From: "florentc" <florentc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplus18: init at 1.8.0
Date: Thu, 11 Aug 2022 20:50:09 +0000
Message-ID: <185499.c1212479491@nixpkgs.nixlore.dev>
In-Reply-To: <185499@nixpkgs.nixlore.dev>
References: <185499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185499#issuecomment-1212479491
X-GitHub-Login: florentc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They called it "The Clarke release" and it has a  new version number v1.8.0.
I think we should update the existing package instead. If they release fixes then we will update accordingly to v1.8.x or above as they do. Let's not introduce another package.

As for the name, they seem to call it "an interactive TLA+ REPL" so `tlarepl` seems the best choice indeed (and we could still rename in the future if another name becomes the general usage in the community at some point).
