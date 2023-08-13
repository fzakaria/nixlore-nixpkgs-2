From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pantheon updates 2023-08-11
Date: Sun, 13 Aug 2023 12:41:52 +0000
Message-ID: <248526.c1676348656@nixpkgs.nixlore.dev>
In-Reply-To: <248526@nixpkgs.nixlore.dev>
References: <248526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248526#issuecomment-1676348656
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are using dark mode and find setting wallpaper in switchboard "no longer works", try `gsettings reset org.gnome.desktop.background picture-uri-dark` - gala is now aware of this key but the switchboard plug does not support it yet. Depend on how the development goes I will see if I should mention that when I add Pantheon 7.1 in 23.11 release notes.
