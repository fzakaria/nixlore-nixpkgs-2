From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solfege: add gdk-pixbuf to nativeBuildInputs
Date: Sat, 03 Dec 2022 10:46:34 +0000
Message-ID: <203892.c1336132960@nixpkgs.nixlore.dev>
In-Reply-To: <203892@nixpkgs.nixlore.dev>
References: <203892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203892#issuecomment-1336132960
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that issue might be hidden for me because I use NixOS / GNOME. I tried to reproduce with `env -i ./result/bin/solfege`, but that failed with `RuntimeError: Gtk couldn't be initialized. Use Gtk.init_check() if you want to handle this case.`
