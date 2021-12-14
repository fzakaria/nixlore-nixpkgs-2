From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Tue, 14 Dec 2021 23:05:36 +0000
Message-ID: <145767.c994122988@nixpkgs.nixlore.dev>
In-Reply-To: <145767@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#issuecomment-994122988
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'd have `noto-sans-cjk`, `noto-serif-cjk`, and then `noto-fonts-cjk` would be an alias to `noto-sans-cjk`. 

Another thing I'm not quite sure about is the variable fonts. The Super OTC contains all the different weights (Demilight, Thin, etc.). Does the variable font contain the settings for those weights so that Demilight etc. show up as choices in the font menu? Or is it not really a substitute? Also https://github.com/googlefonts/noto-fonts/issues/2084 suggests the variable fonts are not hinted.
