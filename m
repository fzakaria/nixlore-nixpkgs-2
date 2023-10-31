From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Tue, 31 Oct 2023 08:04:54 +0000
Message-ID: <188301.c1786698528@nixpkgs.nixlore.dev>
In-Reply-To: <188301@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#issuecomment-1786698528
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ursi Indeed. What's your use case for filtering a store path? I'm wondering because maybe we could also have library functions for that, see also https://github.com/NixOS/nixpkgs/issues/264541. Note that if you need to filter a `lib.sources` value, that will be supported soon with https://github.com/NixOS/nixpkgs/pull/261732.

It does make a lot of sense for `lib.fileset` to not support that though, see https://github.com/NixOS/nixpkgs/issues/264537.
