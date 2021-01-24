From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sun, 24 Jan 2021 16:35:00 +0000
Message-ID: <110512.c766390570@nixpkgs.nixlore.dev>
In-Reply-To: <110512@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#issuecomment-766390570
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a side note I'm not sure if `build-support` is the right place for this to live, but I also don't know where would be better

I believe I have a applied every suggestion now, besides the location for `lib`. Would `pkgs/development/agda-modules` be the correct place? Or do we want to leave it?

> EDIT: I made a mistake here, it should be `{ lib = prev; }` instead of `{ inherit lib; }` above

Of course, I posted it wrong before.
