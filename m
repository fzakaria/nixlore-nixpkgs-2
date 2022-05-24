From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Add buildFromCabalSdist (faster, tested)
Date: Tue, 24 May 2022 10:13:04 +0000
Message-ID: <174176.c1135714995@nixpkgs.nixlore.dev>
In-Reply-To: <174176@nixpkgs.nixlore.dev>
References: <174176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174176#issuecomment-1135714995
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How common do we think would people encounter breakage if we just changed the existing buildFromSdist?
I am a bit careful with adding more functions with subtle differences to our lib.

Do you have a reason for adding those functions in another file then the original one?
