From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-engines.mozc fails to build due to Python 2 being marked insecure
Date: Sat, 21 Jan 2023 22:51:00 +0000
Message-ID: <210698.c1399348397@nixpkgs.nixlore.dev>
In-Reply-To: <210698@nixpkgs.nixlore.dev>
References: <210698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210698#issuecomment-1399348397
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the same issue and forced to migrating to fcitx5

Maybe it would make sense to mark fcitx (fcitx4) and fcitx4 input methods as deprecated and delete them later? Is there a reason to keep 2 versions of fcitx around?
