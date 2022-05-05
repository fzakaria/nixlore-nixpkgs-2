From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kalendar: Icon theme "breeze" not found.
Date: Thu, 05 May 2022 13:08:24 +0000
Message-ID: <170352.c1118527687@nixpkgs.nixlore.dev>
In-Reply-To: <170352@nixpkgs.nixlore.dev>
References: <170352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170352#issuecomment-1118527687
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that error above I was able to deduct akonadi was more to blame here. `rm -rf ~/.local/share/akonad` fixed it. Not having breeze-icon-themes in my shell didn't cause Kalendar to crash this time. So i'm going to close this issue, but this is definitely flakely and will need to be fixed somehow.
