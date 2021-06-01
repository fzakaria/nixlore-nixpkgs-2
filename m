From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 08:13:54 +0000
Message-ID: <125180.c851925687@nixpkgs.nixlore.dev>
In-Reply-To: <125180@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#issuecomment-851925687
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This almost works, except when I add the eyes applet to the panel I get:

`.gnome-panel-wr[1562]: Settings schema 'org.gnome.gnome-applets.geyes' is not installed`

And gnome-panel crashes. I vaguely know about the `glib` setupHook stuff related to this but I'm not sure how I could plumb in the environment variables at runtime. Could you help @jtojnar?
