From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Tue, 05 Jul 2022 22:58:03 +0000
Message-ID: <177720.c1175582641@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1175582641
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a 1st stab at an implementation which uses a content-based QCryptographicHash as input for the cache (in-)validation:
https://github.com/qt/qtdeclarative/commit/5106afcd76e377a6bbcdda578b9efd5167447ec0 (just hacked it together, didn't test yet whether this actually compiles & works)
