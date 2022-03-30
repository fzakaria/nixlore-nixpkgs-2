From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: enable tests
Date: Wed, 30 Mar 2022 20:14:58 +0000
Message-ID: <151035.c1083581411@nixpkgs.nixlore.dev>
In-Reply-To: <151035@nixpkgs.nixlore.dev>
References: <151035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151035#issuecomment-1083581411
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On top of this I've discovered it happens when built by nix with the sandbox and syscall filters **disabled**. So it's puzzling to me what else is special about the environment.
