From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 13:02:08 +0000
Message-ID: <227420.rc1174412008@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.dc71f104174b@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.dc71f104174b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174412008
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix

ldd doesn't seem to be happy, which autoPatchelfHook would have noticed: https://gist.github.com/SomeoneSerge/4caf74e8ec78e0992a57eb99ec7b23a7
