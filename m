From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: improve zfs/docker support
Date: Sat, 05 Jun 2021 05:54:28 +0000
Message-ID: <118801.c855189299@nixpkgs.nixlore.dev>
In-Reply-To: <118801@nixpkgs.nixlore.dev>
References: <118801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118801#issuecomment-855189299
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the future of k3s will be containerd rather than docker, I decided not to enable docker by default for now. I only left adding zfs to k3s's PATH for now, which should be rather uncontroversial.
