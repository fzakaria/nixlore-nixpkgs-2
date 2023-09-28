From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 28 Sep 2023 10:37:02 +0000
Message-ID: <254813.c1738896199@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1738896199
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be merged now.

 * The question about whether to call `lib.mdDoc` or not is still pending a reply from the documentation team, but I think that's quite minor.
 * I decided to restrict `meta.platforms = [ "aarch64-darwin" "aarch64-linux" "x86_64-darwin" "x86_64-linux" ]`. The PR is an improvement and worth merging also for the aforementioned platforms only. These platforms are tested. I believe `meta.platforms = lib.platforms.all` was a pretty bold claim in https://github.com/NixOS/nixpkgs/pull/218422/files#diff-f63e8d39c3c32ebf5329f54e8dbdeb8c60e79fd2bb82601a1de03db4046143ffR83 anyway, and I am not willing to go down the rabbit hole of cross-compiling/emulating `aarch32` let alone other more exotic ISAs.
