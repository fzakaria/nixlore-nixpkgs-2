From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux
Date: Fri, 28 Jul 2023 14:49:47 +0000
Message-ID: <245874.c1655819986@nixpkgs.nixlore.dev>
In-Reply-To: <245874@nixpkgs.nixlore.dev>
References: <245874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245874#issuecomment-1655819986
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick repro for the issue:
Clone https://github.com/codehub8/repro-linux.git
and then switch to cloned repository and run;
`$> nix-build`
You will see the same issue in log. If you remove `extraConfig` from `kernel/linux/default.nix` it compiles without any error.
