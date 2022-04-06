From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal: enable tests
Date: Wed, 06 Apr 2022 01:27:50 +0000
Message-ID: <167455.c1089625311@nixpkgs.nixlore.dev>
In-Reply-To: <167455@nixpkgs.nixlore.dev>
References: <167455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167455#issuecomment-1089625311
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm referring to the size of `postPatch`. Anything more than a couple of lines (either substituteInPlace or rm) doesn't seem like a good idea, more of a maintainability burden. Are you going to add yourself as a maintainer for this package to ensure that `doCheck`/`postPatch` continue to work with new versions?
