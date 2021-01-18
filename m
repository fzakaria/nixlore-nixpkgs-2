From: "claudiiii" <claudiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.6.2 -> 2.6.3
Date: Mon, 18 Jan 2021 17:22:58 +0000
Message-ID: <109800.c762381561@nixpkgs.nixlore.dev>
In-Reply-To: <109800@nixpkgs.nixlore.dev>
References: <109800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109800#issuecomment-762381561
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the issues detected by nixpkgs-hammering and can reproduce the darwin failure locally when using a sandboxed build. It seems like this is the same error as #97194.
