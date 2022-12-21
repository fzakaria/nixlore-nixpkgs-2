From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Wed, 21 Dec 2022 23:45:30 +0000
Message-ID: <207135.c1362225258@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1362225258
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is no secret that updating the bootstraps to a more recent GCC will (probably, I haven't independently confirmed yet) work, the question is if we want to do it? I am not sure what the official process is for updating the bootstraps, or what constraints there might be on GCC versions in them.

And even right now there is a [draft PR](https://github.com/NixOS/nixpkgs/pull/206907) to upgrade to GCC 12 by default which might cause the bootstrap to need to be re-updated if there is a big change which needs a new bootstrap `libgcc_s.so` again. Unfortunately this is not really a correct solution which is why I think there has been hesitance to do it.
