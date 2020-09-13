From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox segfaults immediately when started (if using hardened NixOS profile)
Date: Sun, 13 Sep 2020 18:26:02 +0000
Message-ID: <97898.c691706531@nixpkgs.nixlore.dev>
In-Reply-To: <97898@nixpkgs.nixlore.dev>
References: <97898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97898#issuecomment-691706531
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 04:39 13.09.20, Alexander Bakker wrote:
> Yes, still the same crash after ``mv ~/.mozilla ~/.mozilla_backup``.

That is weird. I've just ran the same binary (`nix build /nix/store/mc47vql2pjjkx9rqshx6klf89v4rhslq-firefox-unwrapped-80.0.1 && ./result/bin/firefox`).

And it works just fine for me. What kind of environment are you running
in? Any specific GPU? Anything in `LD_LIBRARY_PATH` or `LD_PRELOAD` that
could interfere with this?
