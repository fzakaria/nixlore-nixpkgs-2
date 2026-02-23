From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: Define RequiresMountsFor as a list
Date: Mon, 23 Feb 2026 06:09:28 +0000
Message-ID: <227467.c3942879799@nixpkgs.nixlore.dev>
In-Reply-To: <227467@nixpkgs.nixlore.dev>
References: <227467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227467#issuecomment-3942879799
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns out to be unnecessary based on how the various systemd settings are translated into unit files (single values are turned into lists, and all lists are concatenated).  I don't know why I thought it was necessary in the past, but I may have just ran into some other bug I did not understand.
