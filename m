From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] python3Packages.protobuf: fix drv version
Date: Sun, 06 Nov 2022 12:36:58 +0000
Message-ID: <194111.c1304792086@nixpkgs.nixlore.dev>
In-Reply-To: <194111@nixpkgs.nixlore.dev>
References: <194111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194111#issuecomment-1304792086
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erdnaxe Thanks for the test.
This PR should not cause MORE breakage. Those packages requiring `protobuf < 4` are already failing because python check the  package metadata, which is already correct, instead of the drv `version`.

I think we should fix them individually in `master` rather than here, to prevent further conflicts.
