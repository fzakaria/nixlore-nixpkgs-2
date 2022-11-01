From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: allow running scripts
Date: Tue, 01 Nov 2022 13:49:46 +0000
Message-ID: <198950.r1163362452@nixpkgs.nixlore.dev>
In-Reply-To: <198950@nixpkgs.nixlore.dev>
References: <198950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198950#pullrequestreview-1163362452
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this is just addressing the symptom rather than the actual problem. I think there should be a way to override the flags as a whole rather than special casing a particular flag.

I think it's probably acceptable. I can imagine some situations in which we'd want to disable `--ignore-engines` too. In fact, I think having it on by default is wrong and users should opt in to ignoring engine version mismatches or they should instead override the nodejs version used by yarn2nix.
