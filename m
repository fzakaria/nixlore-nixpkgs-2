From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnvidia-container-1.0.6.drv fails to build: missing rpcgen
Date: Sat, 24 Oct 2020 14:50:34 +0000
Message-ID: <101517.c715925842@nixpkgs.nixlore.dev>
In-Reply-To: <101517@nixpkgs.nixlore.dev>
References: <101517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101517#issuecomment-715925842
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me as well

Seems to be missing rpcgen in buildInputs

https://github.com/NixOS/nixpkgs/blob/4a704c653b06b423b771f92af4f5c069df7dd682/pkgs/applications/virtualization/nvidia-docker/libnvc.nix#L45-L47
