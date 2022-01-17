From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.arteplussept: init at 1.1.1
Date: Mon, 17 Jan 2022 03:32:07 +0000
Message-ID: <154523.c1014108470@nixpkgs.nixlore.dev>
In-Reply-To: <154523@nixpkgs.nixlore.dev>
References: <154523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154523#issuecomment-1014108470
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dschrempf :wave: sorry to come back to this but I was doing some `kodi` work and noticed this:

https://github.com/known-as-bmf/plugin.video.arteplussept/blob/bb3e82a7b66b4a1494e5c138a0297289d9cb1c00/addon.xml#L7

> I tested the plugins and they work on my Linux machine.

Are you sure it isn't incidental to another addon being installed that this one works? I think you need to add `dateutil` to the list of dependencies.
