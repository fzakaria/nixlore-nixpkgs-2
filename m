From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 14:59:27 +0000
Message-ID: <123103.c841672824@nixpkgs.nixlore.dev>
In-Reply-To: <123103@nixpkgs.nixlore.dev>
References: <123103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103#issuecomment-841672824
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the worst case we could make the change linux-only for now or something.

The linux builders should be able to chew through it in a day. Darwin will suffer greatly as it takes many days for it to complete a stdenv rebuild; and darwin has been delaying staging-next enough already. Delaying staging-next any further is now taking away from doing stabilization from the next staging-next.
