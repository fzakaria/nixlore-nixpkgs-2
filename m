From: "HarryMakes" <HarryMakes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Tue, 07 Jul 2020 05:53:24 +0000
Message-ID: <91552.c654618771@nixpkgs.nixlore.dev>
In-Reply-To: <91552@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#issuecomment-654618771
X-GitHub-Login: HarryMakes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback! I found a reference regarding such migration over here: https://github.com/rust-embedded/itm/pull/24#issue-246096725

Other than renaming my package and the title of this pull request, can I keep my forked branch name as-is or must I rename the branch as well?

---

Edit: While `itm-tools` is the currently-supported version, it appears that there is no official release of it yet and hasn't been updated for more than half a year. `itmdump` however has an official latest release of v0.3.1 that is still listed on crates.io, and its non-`itmdump`/binary version has been updated only a few days ago. While I can contact @japaric about the situation, would it be more appropriate to keep `itmdump` on nixpkgs?
