From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Wed, 07 Aug 2024 22:04:12 +0000
Message-ID: <245379.c2274427755@nixpkgs.nixlore.dev>
In-Reply-To: <245379@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#issuecomment-2274427755
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Hopefully) not stale anymore, still interested in getting this in *eventually*.

- Moved the existing `sed` stuff into a patch as requested
- `nixfmt` while we're touching the file, just to reduce potential future nitpicking abit
- Reordered `outputs`, `buildInputs` and `propagatedBuildInputs` as requested, just to get that complaint off the table as well (though I still fail to see the point in insisting on that, since this is really just asking for an entire reorder of the file now…)
- Added `withClang` option to allow opting into `qdoc` building
