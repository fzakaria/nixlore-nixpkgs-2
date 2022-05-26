From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: add option to disable systemd support
Date: Thu, 26 May 2022 21:53:50 +0000
Message-ID: <174774.c1139093863@nixpkgs.nixlore.dev>
In-Reply-To: <174774@nixpkgs.nixlore.dev>
References: <174774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174774#issuecomment-1139093863
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this also disables hw discovery/hotplug via udev. If udev without systemd is something that is wanted to with pipewire, a separate dependency for just udev should be added. (I don't know how feasible such a setup is nowadays)
