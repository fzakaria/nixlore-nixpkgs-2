From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: align to docs, support dynamic flags in `preCheck` script
Date: Mon, 19 Sep 2022 18:45:15 +0000
Message-ID: <191948.r1112716241@nixpkgs.nixlore.dev>
In-Reply-To: <191948@nixpkgs.nixlore.dev>
References: <191948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191948#pullrequestreview-1112716241
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> so this PR aligns the script behavior to the docs/stdenv instead of just updating the docs to match the current implementation.

Please do this instead. It looks like I forgot to change the docs after https://github.com/NixOS/nixpkgs/pull/185430#discussion_r943257522 -- `unittestFlagsArray` is correct (for now, anyways).
