From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Auto format and resize with systemd
Date: Tue, 30 May 2023 10:29:23 +0000
Message-ID: <234877.c1568190936@nixpkgs.nixlore.dev>
In-Reply-To: <234877@nixpkgs.nixlore.dev>
References: <234877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234877#issuecomment-1568190936
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `f2fs` seems an unfortunate breaking change as it's a popular file system format for phones or other devices using flash memory (e.g. Mobile NixOS probably uses it). Apart from that LGTM but let's maybe bump the Mobile NixOS people?
