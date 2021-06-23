From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Wed, 23 Jun 2021 10:23:09 +0000
Message-ID: <116646.c866718214@nixpkgs.nixlore.dev>
In-Reply-To: <116646@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#issuecomment-866718214
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it's too late for that now (it can be a breaking change if you depend on `llvmPackages_latest`) but I suppose if someone would offer / be able to properly test it for Nixpkgs we could consider backporting it (someone would have to ACK it though and we lack LLVM maintainers).
