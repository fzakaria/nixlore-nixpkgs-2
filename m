From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer] The game cannot detect the tablet.
Date: Sun, 05 Nov 2023 12:14:27 +0000
Message-ID: <146636.c1793720034@nixpkgs.nixlore.dev>
In-Reply-To: <146636@nixpkgs.nixlore.dev>
References: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636#issuecomment-1793720034
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After applying that and a reboot it did indeed seem to fix osu's tablet configuration.
> 
> Could the kernelModule blacklist and the udev rule be made into config options? (also this issue can finally be closed, as there is a good workaround)

We can always create a module, like `programs.osu-lazer`, but considering how NixOS works it is impossible to have the "package" itself do so.
