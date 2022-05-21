From: "isobit" <isobit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add option to configure monitors.xml
Date: Sat, 21 May 2022 19:07:50 +0000
Message-ID: <107850.c1133753586@nixpkgs.nixlore.dev>
In-Reply-To: <107850@nixpkgs.nixlore.dev>
References: <107850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107850#issuecomment-1133753586
X-GitHub-Login: isobit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thought was that the `/run/gdm` home setup was enough of a quirk of the NixOS GDM setup that it would be helpful to have an option that handles the symlinking, if users wanted a system level config (as opposed to `~/.config/monitors.xml`). If you feel strongly though I'm fine closing this and keeping it in my personal config.

To elaborate a bit, the issue that I and other users in the discourse thread ran into was needing the config to exist at the system level so that even the GDM login screen would display on a preferred monitor, so `~/.config/monitors.xml` was insufficient. It wasn't apparent how that could be configured since it wasn't simply the config file itself.
