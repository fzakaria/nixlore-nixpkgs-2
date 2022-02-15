From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run is missing gmp
Date: Tue, 15 Feb 2022 11:38:57 +0000
Message-ID: <93169.c1040172113@nixpkgs.nixlore.dev>
In-Reply-To: <93169@nixpkgs.nixlore.dev>
References: <93169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93169#issuecomment-1040172113
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as pointed out by t-paul,
appimage specifically assumes GMP is provided by the system

https://github.com/AppImage/pkg2appimage/blob/227f2001063cf205d8010da80ed178c3797e4d37/excludelist#L219
