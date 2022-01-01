From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail.wrappedBinaries has no effect
Date: Sat, 01 Jan 2022 05:20:24 +0000
Message-ID: <152852.c1003508394@nixpkgs.nixlore.dev>
In-Reply-To: <152852@nixpkgs.nixlore.dev>
References: <152852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152852#issuecomment-1003508394
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually only put it in `environment.systemPackages` because I did not realise that the `firejail.wrappedBinaries` option would work without specifying the package there.  I am running a bare window manager, and almost completely ignore `.desktop` files, so the solution for me is to simply remove it from `systemPackages`.

I have submitted a pull request that tries to clarify the description of `firejail.wrappedBinaries`, and I consider this issue resolved.  Thank you very much for your help here!
