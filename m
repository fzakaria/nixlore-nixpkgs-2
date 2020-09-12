From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Sat, 12 Sep 2020 11:32:49 +0000
Message-ID: <95880.c691474192@nixpkgs.nixlore.dev>
In-Reply-To: <95880@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#issuecomment-691474192
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl NixOS is a pretty bleeding edge distro. Unfortunately inconvenient changes happen. I really like the welcoming and collaborative nature of the NixOS community so when I ask: "is this migration really that big of a hassle?" I'm just trying to better understand your perspective.

Here is my perspective: I manage upwards of 40 NixOS machines, each of which has a number of changes required to migrate to `20.09`. Out of all the changes required to migrate to `20.09` I personally see `extraConfig` to `settings` as one of the least impacting and quickest to manage.

So now that we have had this discussion what can you do if you're still not satisfied with the situation? I would be disappointed if you made a PR add `extraConfig` back, but I wouldn't discourage it. If you see this as a breaking which isn't acceptable then we can quickly talk to the module maintainers and release managers to get your PR into `20.09`. I hope you don't feel this way still, but I'll respect your opinion and try to support your efforts the best I can.
