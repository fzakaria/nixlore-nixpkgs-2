From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: conditionalize the nonexistent sysroot hack
Date: Wed, 01 Feb 2023 06:03:58 +0000
Message-ID: <213738.c1411512540@nixpkgs.nixlore.dev>
In-Reply-To: <213738@nixpkgs.nixlore.dev>
References: <213738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213738#issuecomment-1411512540
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have a solution that will make everybody happy: no patches to gcc and does not use nonexistent-sysroot at all.

I'm running some test builds overnight and will clean it up in the morning, but the key insight is in:

- https://github.com/NixOS/nixpkgs/pull/213909
