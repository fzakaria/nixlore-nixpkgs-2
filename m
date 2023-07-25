From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.7 -> 1.9.8 and redo package
Date: Tue, 25 Jul 2023 11:54:22 +0000
Message-ID: <245170.c1649688777@nixpkgs.nixlore.dev>
In-Reply-To: <245170@nixpkgs.nixlore.dev>
References: <245170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245170#issuecomment-1649688777
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is a yarn 2 / berry lockfile. we don't have a solution for those yet. please add a comment that this is why fetchYarnDeps is not used.

According to this documentation here it can be told to download dependencies for a list of supported platforms: https://yarnpkg.com/configuration/yarnrc#supportedArchitectures
Which should fix the hash mismatch
