From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: 949.0.1 -> 973.0.1
Date: Wed, 19 Oct 2022 06:59:44 +0000
Message-ID: <185656.c1283525596@nixpkgs.nixlore.dev>
In-Reply-To: <185656@nixpkgs.nixlore.dev>
References: <185656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185656#issuecomment-1283525596
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's weird. I do often use Rust, but don't know a lot about rustc itself. However, it looks like that error is about the prebuilt bootstrap rustc failing to parse the prebuilt libcore? Which is strange, because none of it is produced by a Nix toolchain.

I can try investigate a bit more later, but depending on your schedule for staging-next, we may have to simply revert at some point. There is not an immediate need for this upgrade for me personally, and I've only seen one other person mention it out of curiosity if it maybe fixed a crash.
