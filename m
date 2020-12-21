From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 20.3.1
Date: Mon, 21 Dec 2020 21:38:07 +0000
Message-ID: <107339.c749208940@nixpkgs.nixlore.dev>
In-Reply-To: <107339@nixpkgs.nixlore.dev>
References: <107339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107339#issuecomment-749208940
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why the PR didn't appear in the GH search but the update was already merged into staging like @xaverdh already replied. I guess we can close this issue then :)

PS: If you need some Mesa updates faster you could use the internal NixOS option `hardware.opengl.package` and point that to the newer `mesa.drivers` (from a different "channel", using an overlay, etc.). That way you don't need to rebuild almost your whole system.
