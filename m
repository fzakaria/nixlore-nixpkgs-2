From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Fri, 01 Apr 2022 12:17:47 +0000
Message-ID: <160097.c1085827269@nixpkgs.nixlore.dev>
In-Reply-To: <160097@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#issuecomment-1085827269
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as pulseaudio-modules-bt isn't outright broken, I'd prefer to defer its removal to a later PR. I think it makes sense to give users some more time for migration to the native bluetooth support.

I checked again, the system still builds with `pulseaudio-modules-bt` as a `pulseaudio.extraModules`, so the deprecation can happen in a follow up PR.
