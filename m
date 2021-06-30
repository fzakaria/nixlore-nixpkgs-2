From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] malloc: scudo allocator - remove hardcoded x86_64
Date: Wed, 30 Jun 2021 16:02:43 +0000
Message-ID: <128504.c871530960@nixpkgs.nixlore.dev>
In-Reply-To: <128504@nixpkgs.nixlore.dev>
References: <128504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128504#issuecomment-871530960
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind that `environment.memoryAllocator.provider` causes issues in many cases: https://github.com/NixOS/nixpkgs/issues/100799
