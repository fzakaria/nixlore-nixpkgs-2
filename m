From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam-fhsenv: fix Proton
Date: Sat, 10 Jul 2021 02:01:09 +0000
Message-ID: <129805.c877537561@nixpkgs.nixlore.dev>
In-Reply-To: <129805@nixpkgs.nixlore.dev>
References: <129805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129805#issuecomment-877537561
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should probably pass llvm through `passthru` and reference that. just incase mesa needs to diverge from llvm latest
