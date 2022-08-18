From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Thu, 18 Aug 2022 07:15:17 +0000
Message-ID: <186834.c1219121060@nixpkgs.nixlore.dev>
In-Reply-To: <186834@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#issuecomment-1219121060
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 packages failed to build:
linuxPackages_5_4_hardened.nvidia_x11_beta linuxPackages_5_4_hardened.nvidia_x11_beta_open linuxPackages_latest-libre.nvidia_x11_beta linuxPackages_latest-libre.nvidia_x11_beta_open

> 38 packages built:

Looks like it is a transient problem with linux kernels that aren't in the binary cache yet, unrelated to this PR.
