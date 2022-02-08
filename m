From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Tue, 08 Feb 2022 23:51:12 +0000
Message-ID: <158669.c1033177585@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1033177585
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read a bit backlog in the hls channel. Apparently no one is really convinced that dynamic linking will solve an actual problem, but they do think so.

Sadly, I don’t believe that users will know, that they need to open an issue, against nixpkgs, when they encounter an issue like this.

My gut feeling is that the correct way forward would be to reduce the wrapper to the current default ghc, enable dynamic linking by default and document this accordingly.

To get better caching in that case: I wonder: Do we need the remove references part if the closure size is screwed anyways?
