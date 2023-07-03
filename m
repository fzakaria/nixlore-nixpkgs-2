From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/*: unhide remaining systemd stage-1 options
Date: Mon, 03 Jul 2023 12:44:31 +0000
Message-ID: <240601.c1618192412@nixpkgs.nixlore.dev>
In-Reply-To: <240601@nixpkgs.nixlore.dev>
References: <240601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240601#issuecomment-1618192412
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you indicate in the option descriptions for bcache, lvm, and swraid that the options are only relevant in systemd initrd?

For all options not under `boot.initrd.systemd.*`, I've now added descriptions indicating they will only be used with systemd stage-1, based on what was in the existing descriptions in `boot.initrd.services.udev`
