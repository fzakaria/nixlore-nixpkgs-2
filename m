From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox gets 'stuck' while starting for the first time
Date: Thu, 16 Mar 2023 10:23:51 +0000
Message-ID: <221452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221452
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When starting Firefox from the GNOME dock on a new login session, it gets 'stuck': there are firefox processes running (and starting Firefox again correctly gives the 'firefox is already running but not responding' error). After killing it, starting it again seems to work fine.

I can reproduce this fairly reliably on a newly-installed NixOS unstable machines with GNOME. (I don't see it on my regular development laptop with NixOS unstable and sway, though)

/cc @hexa @lovesegfault

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221452
