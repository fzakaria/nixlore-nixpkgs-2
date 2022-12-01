From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Thu, 01 Dec 2022 00:09:37 +0000
Message-ID: <201951.c1332922524@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1332922524
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point I think the main issue with 100% unicode coverage is CJK - Noto / unifont cover the rest. hanazono has CJK Unified Ideographs Extensions A-F, but has not been updated and Unicode 15 is up to Extension H. But from the [table](https://www.babelstone.co.uk/Fonts/Han.html) babelstone-han doesn't have anything close to 100%, so I don't know why you would include it. It looks like [plangothik](https://github.com/Fitzgerald-Porthmouth-Koenigsegg/Plangothic/blob/main/README.en.md) provides G/H under the SIL OFL font license, but the readme also says "It is strictly prohibited for any individual, enterprise or team to sell the font file (including but not limited to [...] bundling it with other fonts)", which the OFL license [allows](https://scripts.sil.org/cms/scripts/page.php?item_id=OFL-FAQ_web#98ed3755), so maybe the license is not actually OFL.
