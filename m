From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: why is not compiled with release mesonFlags?
Date: Mon, 14 Nov 2022 11:36:20 +0000
Message-ID: <201058.c1313544093@nixpkgs.nixlore.dev>
In-Reply-To: <201058@nixpkgs.nixlore.dev>
References: <201058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201058#issuecomment-1313544093
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice if systemd project would just use meson's standard flags for this instead of coming up with their own interface.    `-Dmode` is not a standard convention in meson projects AFAIK
