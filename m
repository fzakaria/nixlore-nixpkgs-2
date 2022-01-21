From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `reanimate-svg` Haskell package is broken due to failing tests
Date: Fri, 21 Jan 2022 16:13:33 +0000
Message-ID: <153078.c1018652457@nixpkgs.nixlore.dev>
In-Reply-To: <153078@nixpkgs.nixlore.dev>
References: <153078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153078#issuecomment-1018652457
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream has a green CI and a successful run 2 months ago (whereas the version tag is from nearly a year ago), I'd suspect that the test setup doesn't work with NixOS for some reason I don't fully understand. So probably disable the tests...?
