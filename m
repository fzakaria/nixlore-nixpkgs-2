From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: 3.1.1 -> 4.1.0; add meta.mainProgram and other fixes
Date: Tue, 15 Aug 2023 19:28:18 +0000
Message-ID: <249245.r1579257882@nixpkgs.nixlore.dev>
In-Reply-To: <249245@nixpkgs.nixlore.dev>
References: <249245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249245#pullrequestreview-1579257882
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`meta` is missing [`platforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms). That should really be set. Could you please add it?

---

Pretty sure the commit title should use the top-level attribute name by which you'd access the derivation - `muse` - instead of the `pname` - `muse-sequencer`. ~~IMO this discrepancy shouldn't even exist in the first place, but I don't wanna look into the when-why-whynot right now…~~
