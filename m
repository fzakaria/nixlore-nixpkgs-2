From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Warn, that `nixos-install` deletes existing files under /home
Date: Sun, 13 Aug 2023 12:38:59 +0000
Message-ID: <248896.c1676347975@nixpkgs.nixlore.dev>
In-Reply-To: <248896@nixpkgs.nixlore.dev>
References: <248896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248896#issuecomment-1676347975
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It smells to me like you simply didn't declare your home partition in `fileSystems`. Check `mount` whether there's actually anything mounted at `/home`.
