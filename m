From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: remove fixCmakeFiles
Date: Thu, 11 Sep 2025 19:53:53 +0000
Message-ID: <232522.c3282427961@nixpkgs.nixlore.dev>
In-Reply-To: <232522@nixpkgs.nixlore.dev>
References: <232522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232522#issuecomment-3282427961
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got around to tackling this: https://github.com/NixOS/nixpkgs/pull/442167. I no longer consider the purity problems very relevant – at least I don’t believe it makes sense to pay such a high cost to address them only for CMake. However, the patch there should achieve the vast majority of the benefit at a fraction of the cost.
