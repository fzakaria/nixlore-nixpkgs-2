From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: bwrap: can't chdir to $PWD: no such file or directory
Date: Sun, 02 Jul 2023 19:05:03 +0000
Message-ID: <241151.c1616775808@nixpkgs.nixlore.dev>
In-Reply-To: <241151@nixpkgs.nixlore.dev>
References: <241151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241151#issuecomment-1616775808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it fails somewhere in or around bwrap, that is due to our platformio packaging, not esphome.

Tried reproducing below /tmp, wizard and compile worked fine, I don't have any ESP I could reflash right now.
