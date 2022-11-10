From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt not starting guests on boot when onBoot = "ignore"
Date: Thu, 10 Nov 2022 23:21:01 +0000
Message-ID: <171623.c1311033535@nixpkgs.nixlore.dev>
In-Reply-To: <171623@nixpkgs.nixlore.dev>
References: <171623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171623#issuecomment-1311033535
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that libvirtd is socket-activated on NixOS which it isn't out of the box.
