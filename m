From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuiohook: init at 1.2.2
Date: Sat, 16 Jul 2022 01:19:44 +0000
Message-ID: <181660.c1186047964@nixpkgs.nixlore.dev>
In-Reply-To: <181660@nixpkgs.nixlore.dev>
References: <181660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181660#issuecomment-1186047964
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was due to rebasing using a command in my shell history from before I pulled in the maintainer fix from e050f61496a9f0fd3a3a994acfb122ad66547f5b. It ended up manually picking commits from master onto this branch.

A quick reflog and rebase from a more recent commit did the trick.
