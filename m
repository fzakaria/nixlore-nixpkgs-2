From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelfStable: 0.15.0 -> 0.18.0
Date: Tue, 28 Mar 2023 19:04:20 +0000
Message-ID: <222829.c1487456496@nixpkgs.nixlore.dev>
In-Reply-To: <222829@nixpkgs.nixlore.dev>
References: <222829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222829#issuecomment-1487456496
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll have to hold off from updating `patchelf` at least until https://github.com/NixOS/patchelf/issues/482 is fixed. `0.17.2` corrupts too many binaries.
