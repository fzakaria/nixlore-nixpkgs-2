From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPIRV-LLVM-Translator: Add llvm-spirv tool; libclc: 11.0.1 -> 12.0.1
Date: Wed, 04 May 2022 17:50:26 +0000
Message-ID: <162603.r962262550@nixpkgs.nixlore.dev>
In-Reply-To: <162603@nixpkgs.nixlore.dev>
References: <162603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162603#pullrequestreview-962262550
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I applied this to nixpkgs master and did not encounter issues when building an x86_64 NixOS 22.05-pre that depends on this through ffmpeg -> mesa -> libclc. Also, this release has been out for a while, and I would guess it is safe to use.

Reviewed-by: ivan <ivan@users.noreply.github.com>
