From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages: allow hnix-store-{core,remote} 0.5
Date: Sun, 18 Jul 2021 09:02:43 +0000
Message-ID: <129634.c882024919@nixpkgs.nixlore.dev>
In-Reply-To: <129634@nixpkgs.nixlore.dev>
References: <129634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129634#issuecomment-882024919
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we'll need to decide what to do about our hnix patches as well. The commits I originally reverted no longer apply with 0.14.*, so we either need update these patches and vendor them in or bite the bullet and override `relude_1_0_0_1` and `semialign_1_2`, but I have no idea if this causes any issues in reverse dependencies…
