From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] haskellPackages: update stackage and hackage
Date: Tue, 24 Aug 2021 04:24:10 +0000
Message-ID: <135453.c904312490@nixpkgs.nixlore.dev>
In-Reply-To: <135453@nixpkgs.nixlore.dev>
References: <135453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135453#issuecomment-904312490
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is strange since the build does appear to finish. I wonder what ended up going wrong? I wouldn't be surprised if this stopped failing if we just restarted the build, but it would be great if we didn't have to frequently restart darwin builds.

Wouldn't be the first time for this to happen. In principle this can be automated I guess, match for failing builds with a "complete" log and restart...
