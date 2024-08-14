From: "egr-smart" <egr-smart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: AstrillVPN
Date: Wed, 14 Aug 2024 10:27:05 +0000
Message-ID: <247071.c2288393398@nixpkgs.nixlore.dev>
In-Reply-To: <247071@nixpkgs.nixlore.dev>
References: <247071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247071#issuecomment-2288393398
X-GitHub-Login: egr-smart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Install Astrill in distrobox, and your host NixOS also been proxied, work like a charm!

sorry to hijack the issue, but @Oh-noodles would you be able to explain exactly how you setup your distrobox container for Astrill to work inside it? I've installed Astrill on an ubuntu image in distrobox, but when i try to connect to servers it fails - it seems to require some kind of elevated privileges to access tun/tap on the host machine. i've tried running the container with the --priviliged flag but no dice.

did you do anything in particular when you set up your container in distrobox?

UPDATE: For anyone who might end up with the same problems that I was having, it turns out the issue was pretty much entirely caused by using podman as the backend for distrobox. I switched to just using docker and everything pretty much worked out of the box.
