From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Fri, 11 Nov 2022 03:02:54 +0000
Message-ID: <200470.c1311171664@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#issuecomment-1311171664
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main concern is doing too much in 83d240907a69684436ca82df80675a3b0c81e260, specifically referring to the `if` to `filter` change [here](https://github.com/NixOS/nixpkgs/pull/200470/commits/83d240907a69684436ca82df80675a3b0c81e260#diff-a4097ba4f97db205ca8562d9f8b595ec055bd589c19556988babae892f356c7eR249-L236), where it really doesn't relate to the other changes, but it kind of does since the change of `Package::resolved` to `UrlOrString` allows this to happen, mostly. I don't know.

Am I overthinking this? 😅
