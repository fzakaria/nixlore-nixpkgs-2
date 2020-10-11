From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis service: Listen on localhost by default
Date: Sun, 11 Oct 2020 02:17:51 +0000
Message-ID: <100195.c706638972@nixpkgs.nixlore.dev>
In-Reply-To: <100195@nixpkgs.nixlore.dev>
References: <100195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100195#issuecomment-706638972
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should it mention a way to revert to the previous behaviour?

I don't think that is necessary, because the release notes describe what the previous and new behaviour are, and the the option docs explain how to to get the previous behaviour.

> Is this something we want to get into 20.09 if possible?

My feeling is "no" because we're very close to the 20.09 release so it wouldn't get the usual testing of people wo run `unstable` in case there is fallout (even though I find it ulikely), and I it's not security critical because Redis makes it a no-op listener (thus I also think that the **`1.severity: security`** label is not necessary).

It would make 20.09 slightly prettier, but I wouldn't land prettification changes last minute.
