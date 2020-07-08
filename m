From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.28.2 -> 2.29.3
Date: Wed, 08 Jul 2020 15:18:04 +0000
Message-ID: <92716.c655584620@nixpkgs.nixlore.dev>
In-Reply-To: <92716@nixpkgs.nixlore.dev>
References: <92716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92716#issuecomment-655584620
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is an unstable version, see the sidebar in https://webkitgtk.org/news.html. GNOME and GNOME adjacent software typically uses odd minor versions during the development of the next stable (even) version. (Though some software does not follow this policy or we package unstable release because the stable version is too old. Also, GNOME is currently [discussing](https://discourse.gnome.org/t/straw-man-proposal-changing-the-gnome-versioning-scheme/1964) abandoning this policy because people find it confusing.) Some packages avoid even the odd patch versions (GIMP, NetworkManager…) and some designate minor versions 90+ pre-release versions/release candidates.
