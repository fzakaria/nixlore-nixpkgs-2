From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.logitech.wireless.enableGraphical should also add the user to the uinput
Date: Wed, 12 Oct 2022 02:32:29 +0000
Message-ID: <191303.c1275504132@nixpkgs.nixlore.dev>
In-Reply-To: <191303@nixpkgs.nixlore.dev>
References: <191303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191303#issuecomment-1275504132
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't have to fiddle with groups if instead permissions are granted to the current user at the active seat. We'd still need module support of course, but messing with groups shouldn't be needed.
