From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFhsUserenv: don't leak mounts to other processes
Date: Sat, 05 Jun 2021 15:08:55 +0000
Message-ID: <125804.c855253270@nixpkgs.nixlore.dev>
In-Reply-To: <125804@nixpkgs.nixlore.dev>
References: <125804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125804#issuecomment-855253270
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most of the buildFHSUserEnv have migrated over to the bubblewrap version. is this still an issue there?

If I remembered correctly Bubblewrap did not probably work with root users/setuid. Did they fixed that? Some tests shows they might...
