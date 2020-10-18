From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 18 Oct 2020 22:06:55 +0000
Message-ID: <98316.c711430511@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-711430511
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went through hydra logs and the only sort of serious issue I encountered is vips not building: https://hydra.nixos.org/build/128429983/nixlog/3 looks like it might be caused by https://gitlab.gnome.org/GNOME/gobject-introspection/-/issues/359#note_922622

Also opened issue for the g-c-c crash https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/1161
