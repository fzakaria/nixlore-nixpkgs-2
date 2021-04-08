From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Thu, 08 Apr 2021 09:18:58 +0000
Message-ID: <106492.c815600713@nixpkgs.nixlore.dev>
In-Reply-To: <106492@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#issuecomment-815600713
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Izorkin I [applied](https://github.com/stevenroose/nixpkgs/pull/2) the parts where I agreed but I still need to do some testing. Take care with the "+" before the systemd startup commands as they [give root privileges to the process](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=).

fixed in https://github.com/Izorkin/nixpkgs/commit/44434c4fca57409e4ae39b3254955a25300930bd

@stevenroose @mohe2015 can create separate PR? Here you just add a package, and for the service - create a new PR?
