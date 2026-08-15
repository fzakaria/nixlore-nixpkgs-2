From: "in-a-dil-emma" <in-a-dil-emma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Sat, 15 Aug 2026 22:53:48 +0000
Message-ID: <126590.c5304617284@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-5304617284
X-GitHub-Login: in-a-dil-emma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may want to look at [#363068 (comment)](https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5209282821), it resolved the issue for me without the need to rebuild KDE Plasma with the previously shared `XDG_DATA_DIRS` hack. It looks to me to be the saner way to fix this problem in the long run, assuming everyone or most are having this issue for the same reason.

This workaround breaks my desktop theme (making it "high contrast" and making the login screen visually impossible to parse [black text on black background]).

The only working solution for my setup is to re-compile the packages.

Stock Breeze theme btw.

(Please forgive my spelling, I am currently in need of some sleep.)
