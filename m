From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 1.28.0 -> 1.29.0
Date: Sat, 04 Feb 2023 21:54:04 +0000
Message-ID: <213742.c1416858254@nixpkgs.nixlore.dev>
In-Reply-To: <213742@nixpkgs.nixlore.dev>
References: <213742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213742#issuecomment-1416858254
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank This breaks docker-machine-kvm2 (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/docker-machine/kvm2.nix#L4),  inheriting vendorSha256 and this commit changes it to vendorHash.
