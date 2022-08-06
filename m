From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pantheon: libsoup_3 build fixes
Date: Sat, 06 Aug 2022 12:45:03 +0000
Message-ID: <185252.c1207208404@nixpkgs.nixlore.dev>
In-Reply-To: <185252@nixpkgs.nixlore.dev>
References: <185252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185252#issuecomment-1207208404
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I am opening this too early, let me close this for now :upside_down_face: 

I actually managed to launch the pantheon VM myself, but with some more changes and I haven't checked if all of them are required yet.

(Last edit on 21, Sep)

- ~~Patch mutter to support separate sysprof~~ fixed on gnome branch
- ~~Bump gupnp* to latest, check whether libnice, gnome.rygel builds~~ fixed on gnome branch
- ~~For all pantheon packages, patch libchamplain to build against libsoup_3~~ done in follow-up PR
- ~~Bump flatpak to development version~~ done in follow-up PR
- ~~Bump evolution-data-server to 3.45.2, update propagatedBuildInputs~~ fixed on gnome branch
- ~~Don't install elementary-tasks for now, haven't look into how to drop libgdata yet~~ we probably just ~~grop google stuff~~ maybe mark it broken for now...
- ~~Don't install switchboard-plug-applications for now, if you also install switchboard-plug-onlineaccounts, libsoup-2.4 clashes with libsoup-3.0, haven't look into it yet~~ fixed in follow-up PR

And... The VM launches, ~~but the calendar does not show any date numbers. I guess I will need to re-check my patches.~~ weird workaround done
