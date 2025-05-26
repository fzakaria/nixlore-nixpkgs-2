From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Mon, 26 May 2025 17:37:37 +0000
Message-ID: <259641.c2910335440@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2910335440
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pop-os/cosmic-settings/issues/1154

Linking to this issue for visibility if anyone searches Nixpkgs trying to fix it. `cosmic-settings-daemon` will currently hang on shutdown if geoclue2 isn't running. You can avoid this by setting `services.geoclue2.enable = true;`
