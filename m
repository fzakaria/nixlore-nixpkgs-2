From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix darwin build of unar
Date: Wed, 10 Nov 2021 19:00:24 +0000
Message-ID: <145368.c965647291@nixpkgs.nixlore.dev>
In-Reply-To: <145368@nixpkgs.nixlore.dev>
References: <145368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145368#issuecomment-965647291
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it clear: it doesn't seem that `xcodebuild` is picking this option. Searching from my buffer if it was being passed I didn't found any references for `-fno-objc-arc`.
