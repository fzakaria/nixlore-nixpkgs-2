From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtest pkg-config file contains wrong include path
Date: Sat, 17 Oct 2020 16:18:11 +0000
Message-ID: <100834.c711038174@nixpkgs.nixlore.dev>
In-Reply-To: <100834@nixpkgs.nixlore.dev>
References: <100834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100834#issuecomment-711038174
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed in the next release: https://github.com/google/googletest/commit/5126ff48d9ac54828d1947d1423a5ef2a8efee3b#diff-6260d2d82b8af2fa0fbed0abf2b861acd51e17a71d3e1ee58f4e3bb4b5890458

In the meanwhile, we should apply that as patches.
