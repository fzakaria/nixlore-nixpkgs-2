From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sphinx: 5.3.0 -> 7.2.6
Date: Fri, 27 Oct 2023 10:04:03 +0000
Message-ID: <259350.c1782645579@nixpkgs.nixlore.dev>
In-Reply-To: <259350@nixpkgs.nixlore.dev>
References: <259350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259350#issuecomment-1782645579
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @sternenseemann for ghc

We already had a patch for that iirc.

Edit: Looks like that was 2278f9ebe2cc2595f20fb756b7a499699c4fe9c1, and it still gets applied.

Looks like ghc is affected by the same change as libcamera: https://git.libcamera.org/libcamera/libcamera.git/commit/?id=6cb92b523bd60bd7718df134cc5b1eff51cf42e5
