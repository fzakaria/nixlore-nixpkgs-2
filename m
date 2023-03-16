From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Thu, 16 Mar 2023 01:18:53 +0000
Message-ID: <219778.c1471129933@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1471129933
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because of different env and flags we pass into the fetch invocation, the resulting deps are different. I'm trying something like this but I need to still fix it a bit: https://github.com/NixOS/nixpkgs/pull/221390.
