From: "mr360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add devcontainer cli
Date: Fri, 01 Dec 2023 04:10:07 +0000
Message-ID: <213018.c1835425826@nixpkgs.nixlore.dev>
In-Reply-To: <213018@nixpkgs.nixlore.dev>
References: <213018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213018#issuecomment-1835425826
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey man, no worries -- I'm also in the same boat. I got some time off from work and decided to give it a shot. 
I can't do a proper proper nixified solution because of time constraints but this [file](https://github.com/mr360/nix-config/blob/devcontainers_cli_build/module/pkgs/devcontainers-cli.nix) should be good enough for now.

PS: you need to use `sudo ` when calling `devcontainer` because it calls docker under the hood unless you add your user to the `docker` group.

**Edit**: Sometime next week I'll try to push the changes to the nixpkgs repo. Please let me know if you have issues in the meantime.
