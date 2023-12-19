From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-functions-core-tools: build from source + update to 4.0.5413
Date: Tue, 19 Dec 2023 13:11:26 +0000
Message-ID: <258202.c1862733773@nixpkgs.nixlore.dev>
In-Reply-To: <258202@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202#issuecomment-1862733773
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not a fan of how the dotenv builder marks nearly everything executable, but this should be fixed in the dotenv builder not in leaf packages.

Result of `nixpkgs-review pr 258202` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- azure-functions-core-tools

Runs fine and LGTM. Thanks!
