From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 12:47:43 +0000
Message-ID: <256472.r1637737347@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#pullrequestreview-1637737347
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Alongside my response in the other PR (https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1729495061) I vouch for

- Not reverting the whole thing without a good reason
- Fixing cross-compile
- Maybe splitting the module (that is a revert of sudo module changes, and addition of sudo-rs)
- Reverting the test-driver change as you see fit, as it doesn't really affect anything other than stderr being visible
