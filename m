From: "PixelyIon" <PixelyIon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio Native debugging is broken on Canary and Dev
Date: Mon, 29 Mar 2021 22:04:42 +0000
Message-ID: <117985.c809743906@nixpkgs.nixlore.dev>
In-Reply-To: <117985@nixpkgs.nixlore.dev>
References: <117985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117985#issuecomment-809743906
X-GitHub-Login: PixelyIon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this locally as well. It's arbitrarily broken with `Android Studio 2020.3.1 Canary 10` from `Android Studio 2020.3.1 Canary 7` with no viable differences in the derivation that would cause this. It points to an issue with `dontPatchShebangs` where it somehow doesn't work.
