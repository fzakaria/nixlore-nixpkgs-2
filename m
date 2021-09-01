From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-todo: 40.0 -> 40.1
Date: Wed, 01 Sep 2021 12:31:22 +0000
Message-ID: <127223.c910238501@nixpkgs.nixlore.dev>
In-Reply-To: <127223@nixpkgs.nixlore.dev>
References: <127223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127223#issuecomment-910238501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Template should not matter, it [uses mkenums](https://gitlab.gnome.org/GNOME/gnome-todo/-/blob/4710f8fe2375cd74be9c845b77e6d165308a2dc2/src/meson.build#L56-61) like anything else. More likely is just underspecified dependency as mentioned in https://gitlab.gnome.org/GNOME/gnome-todo/-/issues/380#note_1251807.
