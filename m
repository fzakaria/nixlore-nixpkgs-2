From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: make memSize configurable
Date: Tue, 16 Aug 2022 11:08:29 +0000
Message-ID: <186896.c1216488502@nixpkgs.nixlore.dev>
In-Reply-To: <186896@nixpkgs.nixlore.dev>
References: <186896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186896#issuecomment-1216488502
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Images can have a runtime memory quota as well, so to avoid confusion, could you change the parameter name to `buildVMMemorySize`?

Please add it to the documentation in `doc/builders/images/dockertools.section.md`.

@ofborg test docker-tools
