From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsForQt514.qt5.qtwebengine fails to build on master
Date: Sun, 24 Apr 2022 20:08:34 +0000
Message-ID: <169996.c1107909736@nixpkgs.nixlore.dev>
In-Reply-To: <169996@nixpkgs.nixlore.dev>
References: <169996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169996#issuecomment-1107909736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's most likely due to mixing gcc versions, as that's not 100% compatible in C++.  qt514 (and qt512) get overridden to gcc10, whereas the default is gcc11.  (For x86_64-linux; some others have other combinations.)
