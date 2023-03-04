From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.2 -> 1.8.0
Date: Sat, 04 Mar 2023 06:55:25 +0000
Message-ID: <219450.c1454571773@nixpkgs.nixlore.dev>
In-Reply-To: <219450@nixpkgs.nixlore.dev>
References: <219450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219450#issuecomment-1454571773
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/219450/files#diff-4073dfdd14fadf0272addb93753d3a16c70bdca1c71b9c950dd525c8ef85cd5bR1294

node2nix resolves to `analytics-node@5.2.0` , however it's a deprecated version in npmjs. https://www.npmjs.com/package/analytics-node/?activeTab=versions

npm resolves it to 5.1.2, which works properly.

also see https://github.com/NixOS/nixpkgs/pull/217459
