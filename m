From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce `types.anything`
Date: Tue, 15 Sep 2020 19:11:25 +0000
Message-ID: <97119.c692920994@nixpkgs.nixlore.dev>
In-Reply-To: <97119@nixpkgs.nixlore.dev>
References: <97119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97119#issuecomment-692920994
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since the last revision:
- I moved `types.attrs` to the bottom of the type list and added a warning about its problems
- Added an example for `types.anything` in the docs
- Fixed `mergeEqualOption` for when a single function is passed. Now it doesn't error out anymore. Also added a test case to `types.anything` for this
