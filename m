From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (request for new functionality) nixos-rebuild switch not found duplicated packages in /etc/nixos/configuration.nix during build.
Date: Tue, 16 May 2023 11:16:32 +0000
Message-ID: <229887.c1549467901@nixpkgs.nixlore.dev>
In-Reply-To: <229887@nixpkgs.nixlore.dev>
References: <229887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229887#issuecomment-1549467901
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the problem you are trying to solve here?

In my opinion, when executing the `nixos-rebuild switch` command, it should also validate duplicate entries in `environment.systemPackages = with pkgs;` Currently I have duplicate entries related to docker in it. I think that during the execution of the command, the system should detect this error and prevent future actions.. This is my opinion, of course, and in my opinion it is a bug. If this is not the right section to report this type of error please provide a link.
