From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-todo: patch build race away
Date: Thu, 02 Sep 2021 23:26:42 +0000
Message-ID: <136519.c912128166@nixpkgs.nixlore.dev>
In-Reply-To: <136519@nixpkgs.nixlore.dev>
References: <136519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136519#issuecomment-912128166
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably move [enum generation](https://gitlab.gnome.org/GNOME/gnome-todo/-/blob/486c57ca65b7ee08c36de847202fe3b9451d482d/src/meson.build#L56) above [plugins call](https://gitlab.gnome.org/GNOME/gnome-todo/-/blob/486c57ca65b7ee08c36de847202fe3b9451d482d/src/meson.build#L35), call it `gtd_enum_types` and add it to https://gitlab.gnome.org/GNOME/gnome-todo/-/blob/486c57ca65b7ee08c36de847202fe3b9451d482d/src/plugins/meson.build#L6.
