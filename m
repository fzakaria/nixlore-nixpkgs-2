From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: cudatoolkit is necessary in propagatedBuildInputs when cudaSupport is enabled
Date: Fri, 18 Mar 2022 15:35:58 +0000
Message-ID: <164176.c1072527837@nixpkgs.nixlore.dev>
In-Reply-To: <164176@nixpkgs.nixlore.dev>
References: <164176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164176#issuecomment-1072527837
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note you can write

Yes, that is good to have but just not as convenient as `-p abc xyz` imho. Actually my understanding is that that usage of nix-shell is actually a bug/historical accident: https://github.com/NixOS/nix/issues/1401#issuecomment-307357256. I know nix-shell is supposed to just be for "build environments" but that definition can be fuzzy and in my experience has not been how I tend to use nix-shell. But it's good to try to stay on the right side of the spec with these things.

Thanks for your assistance @FRidh! Merging now...
