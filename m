From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium: 4.12.0 -> 4.14.0
Date: Wed, 01 Nov 2023 00:06:20 +0000
Message-ID: <257728.c1788198728@nixpkgs.nixlore.dev>
In-Reply-To: <257728@nixpkgs.nixlore.dev>
References: <257728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257728#issuecomment-1788198728
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your hotfix https://github.com/NixOS/nixpkgs/pull/264386 works only on firefox and doesn't fix other long-standing issues (https://github.com/NixOS/nixpkgs/issues/181035, https://github.com/NixOS/nixpkgs/issues/230232). The need for rebasing shouldn't stop us. Updated selenium to v4.14.0. `postInstall` essentially does what bazel does [here](https://github.com/SeleniumHQ/selenium/blob/selenium-4.14.0/py/BUILD.bazel#L52-L99) in their official repo.
