From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 08 Jan 2021 03:45:24 +0000
Message-ID: <102547.c756528405@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-756528405
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked it at https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/548. It's a peculiar configuration format: you declare "bundles" in /etc/pipewire/media-session.d/media-session.conf, but a given bundle is only enabled if a file with the same name as the bundle exists in /etc/pipewire/media-session.d/
