From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Mon, 31 Oct 2022 22:34:58 +0000
Message-ID: <198317.c1297773630@nixpkgs.nixlore.dev>
In-Reply-To: <198317@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#issuecomment-1297773630
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it works with any location of the system. It will only send data from files that are not hidden in sort order.

The only thing that I don't know how to solve reliably is to check if the key is an absolute path. Right now, tmpfiles gives a warning at activation time.

You can test there by adding the fetchurled nix module to imports, no need to build everything from that master based commit.
