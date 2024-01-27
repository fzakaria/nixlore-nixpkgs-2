From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnm: init, libproxy: use libnm instead of full networkmanager
Date: Sat, 27 Jan 2024 10:07:24 +0000
Message-ID: <241762.c1913104061@nixpkgs.nixlore.dev>
In-Reply-To: <241762@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762#issuecomment-1913104061
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The networkmanager closure is just terrifyingly large, depending on openconnect, systemd, dnsmasq among other things. For people like me that uses nix as a package manager (not NixOS), these are all dead weight :sob: 

And it seems that the libproxy bump turns out to be non-trivial... Can we merge this first before that is sorted out? :pleading_face: Because other apps that depend on networkmanager can also benefit from switching to libnm.
