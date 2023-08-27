From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartctl_exporter ignores nvme devices by default
Date: Sun, 27 Aug 2023 16:09:58 +0000
Message-ID: <210041.c1694704611@nixpkgs.nixlore.dev>
In-Reply-To: <210041@nixpkgs.nixlore.dev>
References: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041#issuecomment-1694704611
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's add a group named `rawio` that udev assigns permissions for the nvme char device to, as was proposed in the upstream systemd issue.

I'm opposed to making the exporter run as root, if we don't have to, sorry.
