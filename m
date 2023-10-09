From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upgrading 22.11 -> 23.05 removes everything from `/sys/class/backlight`
Date: Mon, 09 Oct 2023 07:40:14 +0000
Message-ID: <225902.c1752488217@nixpkgs.nixlore.dev>
In-Reply-To: <225902@nixpkgs.nixlore.dev>
References: <225902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225902#issuecomment-1752488217
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, after upgrading from 23.05 to 23.11 unstable no sort of brightness control works (other than the physical buttons on my monitor) I tried using `nixos-generate-config` which is the answer provided in the discourse [here](https://discourse.nixos.org/t/cannot-control-display-brightness-in-nixos-23-05/29157/2). When I do `light`, I get this message: `No backlight controller was found, so we could not decide an automatic target. The current command will have no effect. Please use -L to find a target and then specify it with -s. `. There's also no `/sys/class/backlight`, either :( \n edit: my computer is an hp elitedesk

Did you make sure you are using the `kernelParams` either manually or from the generator.
