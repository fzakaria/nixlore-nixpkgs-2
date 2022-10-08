From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [staging-next] Various python fixes
Date: Sat, 08 Oct 2022 16:32:39 +0000
Message-ID: <194512.c1272353945@nixpkgs.nixlore.dev>
In-Reply-To: <194512@nixpkgs.nixlore.dev>
References: <194512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194512#issuecomment-1272353945
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message of d180f4424d6bbda867afdfbb754a0ba6d6fc066c said:
- Remove obsolete types-cryptography dependency

While it actualy [introduce](https://github.com/NixOS/nixpkgs/pull/194512/files#diff-53e43da1647394ab9f4927045761c5a3e7d61d916188ebae708f117ace2cef6e) the obsolete `types-cryptography`? Merging error?

~Current `staging-next` has an eval failure of `pyjwt`.~ NVM, the variable is lazy and not evaluated.
