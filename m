From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Wed, 09 Feb 2022 22:30:26 +0000
Message-ID: <158716.c1034265256@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1034265256
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this + #154285 on top of nixos-unstable works nicely for me in wayland mode, it is certainly way more robust than 5.23.5.

I can reproduce the linked issue though, it affects any window that overlaps the activities bar even partially, maximized or not. Windows that don't collide with the bar are not affected.
