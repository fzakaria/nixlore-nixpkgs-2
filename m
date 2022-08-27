From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sat, 27 Aug 2022 23:01:19 +0000
Message-ID: <188086.c1229289147@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1229289147
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Here is the source: [https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/patches/ungoogled-chromium-extension-search-path.patch](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/patches/ungoogled-chromium-extension-search-path.patch) (its a GUIX thing)

I also think it is probably good to point out that the home-manager issues I'm trying to fix are only related to _ungoogled_ chromium. I don't know but I imagine ungoogled is a little more stable in terms of number of potentially breaking releases. 
I could update this PR so that the patch only applies to ungoogled chromium.
I'm not familiar with the chromium codebase so I might not be the best person for the job, but if it makes your life easier I would totally be willing to maintain this patch. Although if we're lucky then the guix guys will keep it up to date for us.
