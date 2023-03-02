From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "noto-fonts-cjk: switch back to variable font"
Date: Thu, 02 Mar 2023 04:07:36 +0000
Message-ID: <205641.c1451271173@nixpkgs.nixlore.dev>
In-Reply-To: <205641@nixpkgs.nixlore.dev>
References: <205641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205641#issuecomment-1451271173
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I googled and found a suggestion that maybe the language is not being set right, so maybe it is showing JP-style glyphs instead of Chinese style. Or it could be the font weight switching. Regardless, I don't think much progress can be made without a reproducible testcase showing the different weights. Then we can report an upstream bug in Qt/KDE and hopefully get it fixed eventually. 

But if it's really random and VF vs no VF has no effect then it would make sense to use the VF - there's no point in using a workaround that doesn't work.
