From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zstd: do not cross-compile tests
Date: Sat, 10 Apr 2021 13:04:26 +0000
Message-ID: <119014.c817133681@nixpkgs.nixlore.dev>
In-Reply-To: <119014@nixpkgs.nixlore.dev>
References: <119014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119014#issuecomment-817133681
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping the evaluation would yield the same result, but `lib.attrsets.mapAttrsToList` reorders `cmakeFlags`.
