From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation-script: Fix dependencies for dry activation
Date: Sun, 12 Sep 2021 12:58:39 +0000
Message-ID: <137508.c917631571@nixpkgs.nixlore.dev>
In-Reply-To: <137508@nixpkgs.nixlore.dev>
References: <137508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137508#issuecomment-917631571
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a relevant problem because when you get to dry-running anything you have already booted your system, hence all Activation Scripts were already run in non-dry mode. This means all things that I can think of (like setting the hostname, loading kernel modules, …) should have already been run at the point you get get the chance to do a dry activation
