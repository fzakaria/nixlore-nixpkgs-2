From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/monero: add dataDir option
Date: Fri, 07 May 2021 22:29:05 +0000
Message-ID: <121746.c834825135@nixpkgs.nixlore.dev>
In-Reply-To: <121746@nixpkgs.nixlore.dev>
References: <121746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121746#issuecomment-834825135
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The convention seems to be to comment out that line, which makes sense, so the `uid` isn't reused, which could cause problems.

Additionally, I believe the `gid` can be removed and commented out as well.
