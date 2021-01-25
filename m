From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor gccForLibs so gcc isn't inadvertently compiled
Date: Mon, 25 Jan 2021 18:14:36 +0000
Message-ID: <100686.c767012329@nixpkgs.nixlore.dev>
In-Reply-To: <100686@nixpkgs.nixlore.dev>
References: <100686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100686#issuecomment-767012329
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK https://github.com/NixOS/nixpkgs/pull/110251 is merged. I agree with @SuperSandro2000 that the package shouldn't be null on the top level. But cc-wrapper should be smarter about "gcc for libgcc and friends" vs "gcc for libstdc++". If you want to take a stab at that, that would be much appreciated!
