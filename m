From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Wed, 07 Apr 2021 17:46:17 +0000
Message-ID: <106492.c815103155@nixpkgs.nixlore.dev>
In-Reply-To: <106492@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#issuecomment-815103155
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I [applied](https://github.com/stevenroose/nixpkgs/pull/2) the parts where I agreed but I still need to do some testing. Take care with the "+" before the systemd startup commands as they [give root privileges to the process](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=).
