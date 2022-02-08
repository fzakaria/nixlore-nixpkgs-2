From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Tue, 08 Feb 2022 20:53:09 +0000
Message-ID: <158669.c1033051052@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1033051052
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not platform specific at all (there seems to be some platform specific component which hardly matters though). What happened is that starting with HLS 1.6.1.1 upstream will enable dynamic linking *by default*. I've so far just reflected the default in nixpkgs in order to keep builds working.

The closure size is a concern of course, and I agree that we should probably default to `dynamic = false` for the wrapper. Just didn't want to take action without consulting with you more or less.
