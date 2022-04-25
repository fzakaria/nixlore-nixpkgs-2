From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Shells autoenable
Date: Mon, 25 Apr 2022 20:14:28 +0000
Message-ID: <142737.r952398621@nixpkgs.nixlore.dev>
In-Reply-To: <142737@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737#pullrequestreview-952398621
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could think of two alternatives:

* The users module activates the shell module (e.g. the shell package could store the corresponding enable option in `passthru`, a bit ugly maybe)
* Let `users.users.<user>.shell` append to `systemPackgaes`. Ugly because it's very hard to opt out of this via merging.
