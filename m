From: "apteryks" <apteryks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Thu, 20 Jul 2023 19:50:40 +0000
Message-ID: <177720.c1644510407@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1644510407
X-GitHub-Login: apteryks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> …and as predicted, other projects making use of reproducible builds ran into the same issue:
> https://cordlandwehr.wordpress.com/2022/11/05/reproducible-builds-read-only-fs-and-how-a-persistent-qml-cache-then-can-ruin-your-day/

And of course, GNU Guix :-) https://issues.guix.gnu.org/64605.  Happy to see a resolution here, even if it's in the form of a workaround.
