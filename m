From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Thu, 29 Jun 2023 06:36:28 +0000
Message-ID: <240183.c1612501782@nixpkgs.nixlore.dev>
In-Reply-To: <240183@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#issuecomment-1612501782
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you please add `pytestCheckHook`, etc. to `nativeCheckInputs`, as the tests may not run?

Then the commit message should be `python310Packages.xxx` for ofborg to build it properly.
see, https://github.com/NixOS/nixpkgs/pull/240343
