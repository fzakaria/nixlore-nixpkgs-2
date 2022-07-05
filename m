From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix build with Linux >=5.18
Date: Tue, 05 Jul 2022 18:01:00 +0000
Message-ID: <180263.c1175342677@nixpkgs.nixlore.dev>
In-Reply-To: <180263@nixpkgs.nixlore.dev>
References: <180263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180263#issuecomment-1175342677
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe the fix I propose is not even necessary anymore. Has the staging iteration containing that fix already landed? Then we should also backport #175433 to staging-22.05 otherwise this will remain broken on stable NixOS.

Looks like you figured it out, we have it in staging, while it's missing in 22.05.
