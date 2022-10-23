From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: fix cross-compilation
Date: Sun, 23 Oct 2022 19:48:16 +0000
Message-ID: <192661.r1152361449@nixpkgs.nixlore.dev>
In-Reply-To: <192661@nixpkgs.nixlore.dev>
References: <192661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192661#pullrequestreview-1152361449
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ofborg has trouble with the cross-compilation, could you check? Also still think that gtest doesn't belong in buildInputs, maybe it should be in checkInputs.
