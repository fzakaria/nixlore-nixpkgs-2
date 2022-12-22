From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Thu, 22 Dec 2022 19:38:41 +0000
Message-ID: <207308.c1363276237@nixpkgs.nixlore.dev>
In-Reply-To: <207308@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#issuecomment-1363276237
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that [macOS tests are broken](https://github.com/NixOS/nixpkgs/pull/207308/checks?check_run_id=10261285123) ([ofborg](https://logs.nix.ci/?key=nixos/nixpkgs.207308&attempt_id=272d2f1b-cb76-4904-87b3-d1fe3de8da76)). I unfortunately do not have a macOS machine available to investigate this. There's a seemingly related issue [here](https://github.com/redhat-developer/vscode-java/issues/756), this may be due to an invalid GRADLE_HOME being in place.
