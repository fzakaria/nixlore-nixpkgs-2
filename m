From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.19
Date: Mon, 10 Oct 2022 21:53:05 +0000
Message-ID: <195182.c1273850961@nixpkgs.nixlore.dev>
In-Reply-To: <195182@nixpkgs.nixlore.dev>
References: <195182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195182#issuecomment-1273850961
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.19 seems to be reasonable compared to the last couple of versions. Vendor hash breakage seems minimal and mostly restricted to packages that are known to be problematic anyway. Average amount of build failures, etc on x86-linux.

I think this time it should be okay to go through staging. However I don't want to merge this until just before we're going to start the next staging-next PR.

cc @mweinelt @vcunat
