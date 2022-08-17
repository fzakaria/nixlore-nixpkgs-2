From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa, raspa-data: init at 2.0.47
Date: Wed, 17 Aug 2022 15:02:10 +0000
Message-ID: <186127.c1218131689@nixpkgs.nixlore.dev>
In-Reply-To: <186127@nixpkgs.nixlore.dev>
References: <186127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186127#issuecomment-1218131689
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround #16182 and make `raspa-data` build by creating an empty `$out` directory.

`enableParallelBuilding = true` to speed up the build of `raspa`.
