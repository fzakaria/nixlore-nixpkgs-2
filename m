From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson bug: initrd currently doesn't build, blocking channels
Date: Tue, 11 Aug 2020 12:13:14 +0000
Message-ID: <95163.c671908836@nixpkgs.nixlore.dev>
In-Reply-To: <95163@nixpkgs.nixlore.dev>
References: <95163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95163#issuecomment-671908836
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But in this case it indeed looks like not enough `X`s since it cuts the path in the middle. Will check the Meson source code now.

It looks like it is too short. This string is the last string in this section before the next elf section comes (checked with radare2).
