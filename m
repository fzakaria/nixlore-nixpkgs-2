From: "dae" <dae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 11 Sep 2023 07:56:54 +0000
Message-ID: <224366.c1713361472@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1713361472
X-GitHub-Login: dae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if this had been around back in May

It wasn't [particularly complicated](https://github.com/ankitects/anki/commit/8c712cd11826a2185e8190f1f8a3461aadefb690). :-)

I'm afraid I can't guarantee I'll remember to update you every time there's a breaking change, so if you wish to keep using anki-sync-server-rs, I'd recommend you check it's still functional after each Anki release. There's at least one more minor protocol change that's likely to land in the next few releases, related to config handling.
