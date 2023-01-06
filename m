From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: make it socket-activated
Date: Fri, 06 Jan 2023 10:22:53 +0000
Message-ID: <207914.c1373440420@nixpkgs.nixlore.dev>
In-Reply-To: <207914@nixpkgs.nixlore.dev>
References: <207914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207914#issuecomment-1373440420
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Socket activation breaks autostart in libvirtd. Upstream doesn't use socket activation either. If you can solve the autostart issue or add an option to explicitely disable autostart support as a NixOS option this might work though.
