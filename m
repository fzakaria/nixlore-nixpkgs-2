From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix issues with GHC outside of stdenv on Darwin
Date: Tue, 08 Jun 2021 09:30:49 +0000
Message-ID: <125367.c856615686@nixpkgs.nixlore.dev>
In-Reply-To: <125367@nixpkgs.nixlore.dev>
References: <125367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125367#issuecomment-856615686
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect so, which is why I'm still marking this as a draft. I'll add the fix to the other GHCs later and merge this into `haskell-updates` for testing.

Eventually I want to separate the wrapper script and the GHC derivation, so we don't need to port such fixes all the time (#123599), but one step at a time.
