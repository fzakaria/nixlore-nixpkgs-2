From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: enable native wayland support with NIXOS_OZONE_WL
Date: Tue, 05 Apr 2022 08:56:32 +0000
Message-ID: <162811.c1088445014@nixpkgs.nixlore.dev>
In-Reply-To: <162811@nixpkgs.nixlore.dev>
References: <162811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162811#issuecomment-1088445014
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that you can set Brave to use wayland now via `brave://flags/#ozone-platform-hint`. Right now _default_ seems to resolve to X11.

~Also note that Brave/Wayland is broken https://github.com/NixOS/nixpkgs/issues/133331 (at least for me at the moment).~
(Did not read the PR carefully enough, I thought it would _just_ add the WL-ENV stuff)
