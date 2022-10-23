From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable amd_pstate
Date: Sun, 23 Oct 2022 13:27:04 +0000
Message-ID: <197295.c1288113254@nixpkgs.nixlore.dev>
In-Reply-To: <197295@nixpkgs.nixlore.dev>
References: <197295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197295#issuecomment-1288113254
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you need to add `boot.kernelParams = ["amd_pstate"];` for this to have any effect.
