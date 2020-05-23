From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastd: v18 -> v19
Date: Sat, 23 May 2020 15:49:24 +0000
Message-ID: <88630.c633080547@nixpkgs.nixlore.dev>
In-Reply-To: <88630@nixpkgs.nixlore.dev>
References: <88630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88630#issuecomment-633080547
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Unicode arrows do not affect the bot's functionality in any way. IIRC, we look for a colon and then split on that to get the package attribute -- we don't care about anything past that colon (though this is probably how we'd implement automatically adding the `8.has: package (update)` label). However, the contributor's guide itself suggests `->` be used, so it would be nice if we could all stick to that convention :wink: 

The real reason evaluations didn't start originally was because of a missing enum variant when dealing with GitHub's API; this has since been fixed.

Side note: ofborg does not look at *PR titles*,  but *commit titles*.
