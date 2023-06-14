From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: add extraPackages option
Date: Wed, 14 Jun 2023 19:46:08 +0000
Message-ID: <230109.c1591877317@nixpkgs.nixlore.dev>
In-Reply-To: <230109@nixpkgs.nixlore.dev>
References: <230109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230109#issuecomment-1591877317
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whats the usecase now for this PR?

To allow having e.g. CRIU in path for the docker daemon such that the docker daemon can perform checkpoints when issued by docker CLI.
