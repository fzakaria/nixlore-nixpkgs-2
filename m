From: "reimundklain" <reimundklain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pidgin-sipe fails to build in nixpkgs-unstable
Date: Fri, 16 Dec 2022 15:51:27 +0000
Message-ID: <196257.c1355123889@nixpkgs.nixlore.dev>
In-Reply-To: <196257@nixpkgs.nixlore.dev>
References: <196257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196257#issuecomment-1355123889
X-GitHub-Login: reimundklain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In **22.05** nix log pidgin-sipe`
...
checking for DBUS... no
...`

In **unstable** nix log pidgin-sipe`
...
checking for DBUS... yes
...`

Not sure how to disable dbus dependency for nix build pkgs/applications/networking/instant-messengers/pidgin-plugins/sipe/default.nix
