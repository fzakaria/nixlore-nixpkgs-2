From: "orangci" <orangci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upgrading 22.11 -> 23.05 removes everything from `/sys/class/backlight`
Date: Mon, 09 Oct 2023 06:46:50 +0000
Message-ID: <225902.c1752428413@nixpkgs.nixlore.dev>
In-Reply-To: <225902@nixpkgs.nixlore.dev>
References: <225902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225902#issuecomment-1752428413
X-GitHub-Login: orangci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, after upgrading from 23.05 to 23.11 unstable no sort of brightness control works (other than the physical buttons on my monitor) I tried using `nixos-generate-config` which is the answer provided in the discourse [here](https://discourse.nixos.org/t/cannot-control-display-brightness-in-nixos-23-05/29157/2). When I do `light`, I get this message: `No backlight controller was found, so we could not decide an automatic target. The current command will have no effect. Please use -L to find a target and then specify it with -s.
`. There's also no `/sys/class/backlight`, either :(
\n edit: my computer is an hp elitedesk
