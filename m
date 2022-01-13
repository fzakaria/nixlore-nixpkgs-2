From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 21.3.x resulting in flickering on Intel GPUs
Date: Thu, 13 Jan 2022 20:32:18 +0000
Message-ID: <153377.c1012493596@nixpkgs.nixlore.dev>
In-Reply-To: <153377@nixpkgs.nixlore.dev>
References: <153377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153377#issuecomment-1012493596
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> integrate the code from the above PR into my nixpkgs tree.

It's the easiest if you use a separate/dedicated Nixpkgs tree for Mesa (`/srv/nixpkgs-mesa` in the example). That way you don't have to rebuild a lot of other packages (which would most likely still take way too long). You can also cherry-pick the commit to `nixos-unstable` (I'd recommend doing that) which saves additional rebuilds (I only tested it that way so no idea how many many builds are currently cached for staging-next).

The rest looks fine. And thanks in advance :)
