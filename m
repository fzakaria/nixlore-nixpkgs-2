From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ImageMagick: Enable Pango when enabling librsvg
Date: Sun, 25 Sep 2022 22:30:43 +0000
Message-ID: <192344.c1257292995@nixpkgs.nixlore.dev>
In-Reply-To: <192344@nixpkgs.nixlore.dev>
References: <192344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192344#issuecomment-1257292995
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/192344/commits/b330050d7faff69cd8296ac702ce90166d50b6b3 doesn't make Pango work, but it does make [simple `label:` text](https://imagemagick.org/Usage/text/#label) work (though obviously only DejaVu Sans from `freefont_ttf` is available). But even without that fix, you can still use absolute paths to other fonts as suggested in https://github.com/NixOS/nixpkgs/issues/153884#issuecomment-1065949506. Should I open a separate PR?
