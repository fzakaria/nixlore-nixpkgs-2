From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discourse: update 3.1.0.beta4 -> 3.1.0
Date: Tue, 22 Aug 2023 14:47:38 +0000
Message-ID: <250735.c1688336395@nixpkgs.nixlore.dev>
In-Reply-To: <250735@nixpkgs.nixlore.dev>
References: <250735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250735#issuecomment-1688336395
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also @Ma27 and @kira-bruneau patched this expression lately... pinging you two here.

Oh yep, the change I made was to account for building dart-sass-embedded from source.

> This is because of https://github.com/NixOS/nixpkgs/pull/240000 🫠

🫠 I like that general approach, but not really sure why it'd break discourse. It also looks like dart-sass-embedded isn't needed anymore either (now that the embedded part was merged into dart-sass). We should probably deprecate it once discourse is updated.
