From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Mon, 30 Aug 2021 13:24:49 +0000
Message-ID: <135877.c908341256@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-908341256
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to commit messages for `entitlements.sh`, it exists because:

> However, the signature gets invalidated because meson modifies the code
> to fix dynamic library install names during the install process.

The commit messages for that file tell more of the story: https://gitlab.com/qemu-project/qemu/-/commits/master/scripts/entitlement.sh
