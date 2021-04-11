From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 1.2.2 -> 1.3.0
Date: Sun, 11 Apr 2021 20:08:41 +0000
Message-ID: <118419.c817365091@nixpkgs.nixlore.dev>
In-Reply-To: <118419@nixpkgs.nixlore.dev>
References: <118419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118419#issuecomment-817365091
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just created a separate package `openimagedenoise_1_2_x` to use for `luxcorerender`. It is somewhat redudant atm, but I guess this is the cleanest solution: the latest version can adapt without regard to `1_2_x` and if it eventually becomes obsolete, we just have to delete one file.
