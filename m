From: "akshaymankar" <akshaymankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop blocks UI with login screen
Date: Thu, 22 Dec 2022 23:20:37 +0000
Message-ID: <205707.c1363432162@nixpkgs.nixlore.dev>
In-Reply-To: <205707@nixpkgs.nixlore.dev>
References: <205707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205707#issuecomment-1363432162
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What GPU do you use?

Its the AMD GPU integrated into Ryzen 7 4800H.

In case someone really wants to get around this: I could get wire-desktop running by deleting these lines: https://github.com/wireapp/wire-desktop/blob/3bb7456e7c194287b853eaee8d23552cfb938ac0/electron/src/main.ts#L343-L352
