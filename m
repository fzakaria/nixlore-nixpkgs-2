From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-driver FOD mismatch
Date: Thu, 27 Jul 2023 09:21:17 +0000
Message-ID: <245687.c1653233062@nixpkgs.nixlore.dev>
In-Reply-To: <245687@nixpkgs.nixlore.dev>
References: <245687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245687#issuecomment-1653233062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because Debian does useless rebases of their patches with no actual changes except line changes which diff/git can resolve itself. We should just pin it to some commit.

eg half of https://salsa.debian.org/multimedia-team/intel-media-driver-non-free/-/commit/04ffb03f744780a55aba311c612d708b00584bb7 is more or less noise
