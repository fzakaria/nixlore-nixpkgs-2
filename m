From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: also build and install floyd.io_events
Date: Sat, 31 Jul 2021 12:05:22 +0000
Message-ID: <131828.c890338532@nixpkgs.nixlore.dev>
In-Reply-To: <131828@nixpkgs.nixlore.dev>
References: <131828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131828#issuecomment-890338532
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please clarify what you need? Some of those files (or their dependencies) won’t build:

> File "./floyd/measure.v", line 2, characters 23-24:
Error: The reference Z was not found in the current environment.

> File "./veric/ghost.v", line 97, characters 9-17:
Error: The reference AV.valid was not found in the current environment.

I think that this is not a packaging issue: the proposed fix modifies the build system. You may want to contact upstream so that they can help you to get what you want.
