From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We should make all .desktop files executable
Date: Fri, 01 Jan 2021 18:37:38 +0000
Message-ID: <107826.c753362370@nixpkgs.nixlore.dev>
In-Reply-To: <107826@nixpkgs.nixlore.dev>
References: <107826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107826#issuecomment-753362370
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of completeness, [this StackeExchange post](https://unix.stackexchange.com/a/373246/48774) also makes a few good points regarding this topic, where I believe the most significant one is:

If a `*.desktop` file would be executable, it would have to be either a supported binary format like ELF or supply a shebang like `#!/usr/bin/env xdg-open`…
