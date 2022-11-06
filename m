From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Sun, 06 Nov 2022 22:22:19 +0000
Message-ID: <177720.c1304909611@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1304909611
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…and as predicted, other projects making use of reproducible builds ran into the same issue:
https://cordlandwehr.wordpress.com/2022/11/05/reproducible-builds-read-only-fs-and-how-a-persistent-qml-cache-then-can-ruin-your-day/
