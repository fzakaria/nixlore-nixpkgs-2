From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use attribute sets for configuration data where we have formatters available
Date: Tue, 29 Dec 2020 14:41:26 +0000
Message-ID: <107849.c752101640@nixpkgs.nixlore.dev>
In-Reply-To: <107849@nixpkgs.nixlore.dev>
References: <107849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107849#issuecomment-752101640
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of this at least for modules where it makes sense, i. e. a one to one mapping is feasible. The corresponding RFC hasn't been merged yet however although some modules are migrating/have already migrated: <https://github.com/NixOS/rfcs/pull/42>

Maybe merging the RFC and making an effort to migrate modules (as long as it [makes sense](https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md#backwards-compatibility-with-existing-modules)) is a good undertaking for 2021 :)
