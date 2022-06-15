From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Wed, 15 Jun 2022 02:38:41 +0000
Message-ID: <125545.c1155918132@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-1155918132
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone sees this again and happens to stumble on this issue, please try just deleting the `qmlcache` subdirectory (`~/.cache/systemsettings/qmlcache` in this case) and see if that does it.
