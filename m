From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchpatch: add `relative`
Date: Thu, 24 Mar 2022 20:04:51 +0000
Message-ID: <165327.c1078110147@nixpkgs.nixlore.dev>
In-Reply-To: <165327@nixpkgs.nixlore.dev>
References: <165327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165327#issuecomment-1078110147
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd drop `preIncludes`, it is unnecessarily confusing and usually not needed. If needs be you can either use `includes` and an appropriate `-p` flag in `patchFlags` or get the patch using multiple `relative` `fetchpatch`es.
