From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: build from source
Date: Thu, 31 Aug 2023 10:20:46 +0000
Message-ID: <252307.c1700769088@nixpkgs.nixlore.dev>
In-Reply-To: <252307@nixpkgs.nixlore.dev>
References: <252307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252307#issuecomment-1700769088
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight Also try this branch (`tidal-hifi-from-source-patch-src`), different problem, seems to have solved the first.

<https://github.com/spikespaz/nixpkgs/tree/tidal-hifi-from-source-patch-src/pkgs/applications/audio/tidal-hifi>

I have moved the `package-lock.json` patch to the `src` of each derivation instead of using `postPatch`. This seems to fix the error I mentioned on Discord, but results in other problems.

If possible I would like to do this with as few wrappers as is feasible.
