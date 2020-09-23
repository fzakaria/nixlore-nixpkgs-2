From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New wxwidgets/wxGTK for KiCad? Alternative to overlay for master?
Date: Wed, 23 Sep 2020 01:03:54 +0000
Message-ID: <98450.c697061012@nixpkgs.nixlore.dev>
In-Reply-To: <98450@nixpkgs.nixlore.dev>
References: <98450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98450#issuecomment-697061012
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe, deep overrides might not be suitable for packages in the `pkgs` scope because that requires more resources to eval. Maintaining a separate scope for `kicad` would defeat the purpose. So I would suggest concentrating on getting things working with a manual override first.
