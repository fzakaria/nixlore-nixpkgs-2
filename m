From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-beta.4.12.5
Date: Sun, 10 Sep 2023 18:52:54 +0000
Message-ID: <253765.c1712910525@nixpkgs.nixlore.dev>
In-Reply-To: <253765@nixpkgs.nixlore.dev>
References: <253765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253765#issuecomment-1712910525
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nyabinary that still needs an unstable version of GTK we don't have in nixpkgs yet.

4.12 and 4.11 all crash when "save and close". i don't want to update the package to a broken state. the packaged version works. so we have to wait here

until then, you can use the flatpak as a workaround: https://flathub.org/apps/org.zrythm.Zrythm
