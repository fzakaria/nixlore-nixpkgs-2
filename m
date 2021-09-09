From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.ipfs: Fix startup after unclean shutdown.
Date: Thu, 09 Sep 2021 01:31:19 +0000
Message-ID: <137113.c915689156@nixpkgs.nixlore.dev>
In-Reply-To: <137113@nixpkgs.nixlore.dev>
References: <137113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137113#issuecomment-915689156
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SIGKILL. In my case this is often sent automatically by systemd after a hung instance fails to quit gracefully.
