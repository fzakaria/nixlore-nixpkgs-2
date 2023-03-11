From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "BPF: Invalid name" warnings when booting into Linux 6.1.15
Date: Sat, 11 Mar 2023 12:54:59 +0000
Message-ID: <220662.c1464906431@nixpkgs.nixlore.dev>
In-Reply-To: <220662@nixpkgs.nixlore.dev>
References: <220662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220662#issuecomment-1464906431
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens when your kernel and your modules come from different instances of a build, e.g. one is substituted and the other isn't. Before https://github.com/NixOS/nixpkgs/pull/181456 this would die entirely on boot. I still haven't found the time to investigate the cause.
