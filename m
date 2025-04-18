From: "puyral" <puyral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: turboprint
Date: Fri, 18 Apr 2025 11:19:45 +0000
Message-ID: <109614.c2815273503@nixpkgs.nixlore.dev>
In-Reply-To: <109614@nixpkgs.nixlore.dev>
References: <109614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109614#issuecomment-2815273503
X-GitHub-Login: puyral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anyone make progress on this?

I've tried to wrap @teburd 's flake in a fhs (with [`buildFHSEnv`](https://ryantm.github.io/nixpkgs/builders/special/fhs-environments/)). This lets me start the app and everything seems to load, however I cannot install a printer because it doesn't have access to some directories.
My progress is available here: https://github.com/puyral/turboprint-nix

When I tried to install a printer, it complains with
```
Could not open freepipes pipe /var/spool/turboprint/<user>/fd
ERROR:
xtpsetup handle_button_main_add(): could not write setup
```
Once I manually created the directory, I still got
```
Could not get a free pipe
ERROR:
xtpsetup handle_button_main_add(): could not write setup
```
I'm a bit at a loss on what to do...
