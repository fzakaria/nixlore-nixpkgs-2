From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreaction: init at 4.2.0
Date: Thu, 22 Jul 2021 06:33:42 +0000
Message-ID: <131024.c884686410@nixpkgs.nixlore.dev>
In-Reply-To: <131024@nixpkgs.nixlore.dev>
References: <131024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131024#issuecomment-884686410
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your `libcsys` package is identical in code to your `coreaction` one, which has `libcsys` in its `buildInputs`. So `libcsys` tried to depend on itself -> infinite recursion.

Oh yo. I did not see at all. Not that package loaded. Thank you so much.
