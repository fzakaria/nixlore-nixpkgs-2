From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-settings-daemon338: fix build with meson 0.61
Date: Wed, 16 Mar 2022 02:37:54 +0000
Message-ID: <164266.c1068671601@nixpkgs.nixlore.dev>
In-Reply-To: <164266@nixpkgs.nixlore.dev>
References: <164266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164266#issuecomment-1068671601
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build gnome-bluetooth against meson with this annotation removed to see if it serves as a workaround: https://github.com/mesonbuild/meson/blob/1be444b4647214dbd9a43084ffbf01ef95a78287/mesonbuild/modules/i18n.py#L154
