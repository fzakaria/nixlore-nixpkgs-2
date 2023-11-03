From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fix for loading libXcursor
Date: Fri, 03 Nov 2023 10:03:37 +0000
Message-ID: <196269.c1792158735@nixpkgs.nixlore.dev>
In-Reply-To: <196269@nixpkgs.nixlore.dev>
References: <196269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196269#issuecomment-1792158735
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still needed?  Changing LD_LIBRARY_PATH breaks any app called from telegram that uses a different glib (like opening a link in telegram-desktop from nixos unstable using firefox from nixos-stable)
