From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidsoap: use youtube-dl from PATH
Date: Mon, 12 Dec 2022 10:27:46 +0000
Message-ID: <205655.c1346237004@nixpkgs.nixlore.dev>
In-Reply-To: <205655@nixpkgs.nixlore.dev>
References: <205655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205655#issuecomment-1346237004
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this is the way. Having to install multiple packages to use a package fully doesn't feel very nix-y.

well liquidsoap works also fine without youtube-dl. so it should be an optional dependency anyway? not sure everybody who runs liquidsoap also needs youtube-dl. IMHO taking it from PATH is the best way. we also don't specify espeak, but there is text2speech functionality for that in liquidsoap.
