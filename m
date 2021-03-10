From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Wed, 10 Mar 2021 00:21:48 +0000
Message-ID: <104712.c794647996@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#issuecomment-794647996
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, SecLists is a big blob of things.

Although, I don't quite agree with you, there are plenty of other things that would fit what is expected from a "wordlist" in there: `Usernames`, `Discovery/` (similar to what `dirbuster` has), `Miscellaneous/` (security questions answers, top domains) to name a few.

"wordlist" is not just for password cracking, it's quite useful to enumerate things in general, or to feed to a grammar based buzzer...
