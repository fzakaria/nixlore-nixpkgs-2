From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unbreak paperspace
Date: Tue, 10 Nov 2020 11:17:33 +0000
Message-ID: <102424.c724637777@nixpkgs.nixlore.dev>
In-Reply-To: <102424@nixpkgs.nixlore.dev>
References: <102424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102424#issuecomment-724637777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102424` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python27Packages.gradient_statsd
- python37Packages.gradient_statsd
- python37Packages.paperspace
- python38Packages.gradient_statsd
- python38Packages.paperspace

  7 packages built:

- python27Packages.click-help-colors
- python37Packages.click-help-colors
- python37Packages.gradient_sdk
- python37Packages.hyperopt
- python38Packages.click-help-colors
- python38Packages.gradient_sdk
- python38Packages.hyperopt

Edit: false positive, they build...
