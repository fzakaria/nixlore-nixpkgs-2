From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: replace wpa_supplicant by iwd
Date: Fri, 01 Dec 2023 01:05:35 +0000
Message-ID: <105561.c1835234064@nixpkgs.nixlore.dev>
In-Reply-To: <105561@nixpkgs.nixlore.dev>
References: <105561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105561#issuecomment-1835234064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess consistency between images could be worth something, just not that much in my opinion.

It requires us to test less and makes debugging issues easier and instructions for all image variants are the same.

> Can’t NetworkManager use the iwd backend on Gnome and Plasma? (although it’s still experimental)

Then that is something we should definitely not set by default.
