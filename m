From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 18 Jan 2025 16:57:37 +0000
Message-ID: <234651.c2599787813@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2599787813
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I addressed @philiptaron's naming suggestions and simplified the documentation.

As the transition process to reduce excluded/removed arguments and limit custom overriders like `overridePythonAttrs` is not `lib.extendMkDerivation`-specific and requires consensus of community members, I removed it from the documentation added by this PR.
