From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.26.4 -> 1.27.0
Date: Mon, 24 Jul 2023 16:29:22 +0000
Message-ID: <244957.c1648235774@nixpkgs.nixlore.dev>
In-Reply-To: <244957@nixpkgs.nixlore.dev>
References: <244957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244957#issuecomment-1648235774
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and seems to run fine (I did a dry run on a real cluster), but we'll need to update `pkgs/applications/networking/cluster/kops/default.nix` to add `kops_1_27` and drop `kops_1_24` and update `pkgs/top-level/all-packages.nix` accordingly.
