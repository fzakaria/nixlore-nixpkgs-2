From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Thu, 27 May 2021 07:51:37 +0000
Message-ID: <117102.c849418969@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-849418969
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I'd also like to help getting wayland desktop to a properly usable state asap

Plasma wayland is currently unusable until https://github.com/NixOS/nixpkgs/issues/118650 is fixed.

As for the "launched by systemd" bit, switching to a new generation still closes the session. Haven't had time to look
at this yet.
