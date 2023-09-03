From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Sun, 03 Sep 2023 09:41:47 +0000
Message-ID: <181866.c1704071426@nixpkgs.nixlore.dev>
In-Reply-To: <181866@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#issuecomment-1704071426
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried updating this. 

v1.1+ adds a dependency on https://github.com/WickedSmoke/faun which isn't currently available on nixpkgs so that would have to be packaged first.

v1.2+ seems to get some git submodule during the build. This isn't allowed in Nix as it strictly separates the phase of getting sources from building things. @WickedSmoke can you shed some light into what this gets exactly, why it was necessary, maybe there's some way to work around it? Many thanks.
