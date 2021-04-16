From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Fri, 16 Apr 2021 14:00:47 +0000
Message-ID: <117081.c821198514@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-821198514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out the librsvg issue. I waited for the stable version to materialize but it never did. Guess it is more rebuilds 🤷‍♀️

Checked all the packages whose version matches `\.\d*[13579]\.|alpha|beta|rc|\.9` to see whether it should be safe to use them:

- tracker – stable
- tracker-miners – stable
- grilo-plugins – stable
- amtk – stable
- folks – unstable, important clean ups
- gnome-multi-writer – rc, only a bugfix
- gnome-online-accounts – rc, only few bugfixes
- gnome3.geary – rc, looks stable enough, important fixes
- vte – ~~rc~~ stable
- gthumb – stable?
- gnome-calendar – ~~rc~~ stable
- adwaita-icon-theme – ~~rc~~ stable
- gnome3.file-roller – alpha, fixes cve
