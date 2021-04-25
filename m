From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot forward ports; iptables does not recognize `--to-destination` option
Date: Sun, 25 Apr 2021 20:13:47 +0000
Message-ID: <120069.c826383123@nixpkgs.nixlore.dev>
In-Reply-To: <120069@nixpkgs.nixlore.dev>
References: <120069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120069#issuecomment-826383123
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I basically remove the `forwardPorts` option and the firewall works fine. I rollback to get internet again when I'm still connected to that network.

I have unlocked the kernel modules and added the other two modules. I thought those were being loaded somehow cause I saw them in the list of modules, but maybe I needed to be more explicit.
