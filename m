From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qutebrowser-qt6 does not follow system cursor theme
Date: Tue, 06 Dec 2022 04:26:11 +0000
Message-ID: <204693.c1338732476@nixpkgs.nixlore.dev>
In-Reply-To: <204693@nixpkgs.nixlore.dev>
References: <204693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204693#issuecomment-1338732476
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been lingering around for long. But qtbase does have replaced the use of libXcursor with libxcb per https://github.com/qt/qtbase/commit/012132c60d625b2de0039bdda3c22a0a8fe2dfe5, I'm not seeing why adding libXcursor to the LD_LIBRARY_PATH of the affected applications do fix the issue as in https://github.com/NixOS/nixpkgs/pull/196269. Hopefully we can fix it one and for all this time.
