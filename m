From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: add extraPackages option
Date: Fri, 16 Jun 2023 18:15:46 +0000
Message-ID: <230109.c1595093844@nixpkgs.nixlore.dev>
In-Reply-To: <230109@nixpkgs.nixlore.dev>
References: <230109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230109#issuecomment-1595093844
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to always add criu to path? Are there more usecases like this? If criu is the only one than I think we don't really need this option.

I don't think it makes sense to always add criu to path since docker checkpoints are an experimental feature that most people probably do not use.

I do not know if there are other use cases than CRIU or if there will be in the future.
