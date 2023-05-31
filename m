From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon wingpanel volume control widget not displaying volume information correctly & pausing media
Date: Wed, 31 May 2023 07:35:37 +0000
Message-ID: <235105.c1569653539@nixpkgs.nixlore.dev>
In-Reply-To: <235105@nixpkgs.nixlore.dev>
References: <235105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235105#issuecomment-1569653539
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably another issue caused by GLib update :upside_down_face:,
I am thinking of [this commit](https://gitlab.gnome.org/GNOME/glib/-/commit/8851112b8de024ff6fb4235a4475ffa6c98973dc) ([related discussion](https://matrix.to/#/!XQQVyIbcAcHFvzmcTl:nixos.org/$_zZe9W3kfT9NwWSTHKHvoVDq1ShqqD3Z3s4YqnwDpwM?via=nixos.org&via=matrix.org&via=envs.net)) but haven't checked [the code](https://github.com/search?q=repo%3Aelementary%2Fwingpanel-indicator-sound+notify%5B%22&type=code) yet.
