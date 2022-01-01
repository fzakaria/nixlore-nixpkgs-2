From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Add vcpkg
Date: Sat, 01 Jan 2022 18:51:18 +0000
Message-ID: <151096.c1003600213@nixpkgs.nixlore.dev>
In-Reply-To: <151096@nixpkgs.nixlore.dev>
References: <151096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151096#issuecomment-1003600213
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres I'm not sure what's the difference between a package and a module...

Maybe I am over-engineering here.

Reading the AUR script, vcpkg uses systemd scripts/services. Therefore I think it requires more integration with the operating system.
Modules are, roughly speaking, designed to "patch" and configure NixOS (the operating system).
