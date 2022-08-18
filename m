From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nuget-to-nix: small fixes, ryujinx: 1.1.213 -> 1.1.223
Date: Thu, 18 Aug 2022 20:33:09 +0000
Message-ID: <187150.c1219932163@nixpkgs.nixlore.dev>
In-Reply-To: <187150@nixpkgs.nixlore.dev>
References: <187150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187150#issuecomment-1219932163
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I was asking about the direct usages of `nuget-to-nix` which won't automatically exclude the SDK packages. If we are going to migrate all/most uses to `passthru.fetch-deps` then it shouldn't be a problem.
