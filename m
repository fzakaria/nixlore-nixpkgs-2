From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Wed, 08 Nov 2023 07:33:53 +0000
Message-ID: <241692.c1801240189@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1801240189
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs No, not off hand. I’d need to reproduce the failure locally and check if it’s linked to the wrong dylibs or something to that effect. The Darwin stdenv doesn’t require updated bootstrap tools for an LLVM update anymore, so this shouldn’t affect the update, but it’s still something that should be looked at and fixed.
