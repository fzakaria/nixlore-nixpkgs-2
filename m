From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npmHooks.npmConfigHook: add npmRoot option
Date: Sat, 20 May 2023 02:57:15 +0000
Message-ID: <230991.c1555444625@nixpkgs.nixlore.dev>
In-Reply-To: <230991@nixpkgs.nixlore.dev>
References: <230991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230991#issuecomment-1555444625
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do the other hooks need `pushd`/`popd` too?

I don't think so, all this is meant to do is allow the installation of dependencies (which is arguably the most annoying part without the hook), just like the Rust hooks.

> It's not the same version. Pre #230092, there's a `nodejs = pkgs.nodejs_14;` in there. That was my motivation for #230092, moving from a soon to me marked EOL nodejs release to a supported one.

Got it, I was looking for something like that, but guess I missed it. Thanks.
