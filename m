From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pycurl: disable failing tests, add SuperSandro2000 as maintainer
Date: Thu, 07 Apr 2022 06:30:15 +0000
Message-ID: <166335.c1091129335@nixpkgs.nixlore.dev>
In-Reply-To: <166335@nixpkgs.nixlore.dev>
References: <166335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166335#issuecomment-1091129335
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are probably failing due to the root CA certs not being available in the build environment and the certificate chain thus not being verifiable. This is just guesswork based on the name of the tests but probably worth checking out.
