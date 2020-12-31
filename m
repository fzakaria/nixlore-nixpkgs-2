From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lint: 0.35.1 -> 0.42.0
Date: Thu, 31 Dec 2020 20:14:40 +0000
Message-ID: <105658.c753085699@nixpkgs.nixlore.dev>
In-Reply-To: <105658@nixpkgs.nixlore.dev>
References: <105658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105658#issuecomment-753085699
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the existing python3{7,8,9}Packages.cfn-lint started to crash on hydra last night (https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.cfn-lint.x86_64-linux), which is blocking all of the downstream dependencies, so it might be a good idea to get this upgrade in.
