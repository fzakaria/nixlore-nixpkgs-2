From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qjson: qt4 -> qt5, clementine: build without qt4 & remove libechonest
Date: Thu, 26 May 2022 01:30:44 +0000
Message-ID: <174646.c1138045928@nixpkgs.nixlore.dev>
In-Reply-To: <174646@nixpkgs.nixlore.dev>
References: <174646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174646#issuecomment-1138045928
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libechonest is still expecting the qt4 version, so it will break with this. I suggest you mark that as broken as part of this PR. It’s unmaintained for years anyway.
