From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv fails to build on certain systems
Date: Sat, 26 Dec 2020 19:55:49 +0000
Message-ID: <107657.c751390480@nixpkgs.nixlore.dev>
In-Reply-To: <107657@nixpkgs.nixlore.dev>
References: <107657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107657#issuecomment-751390480
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reason to think this is cpu related. https://github.com/libuv/libuv/blob/v1.x/test/test-fs.c#L1439 , might be FS, kernel or env related. Works 4/4 times on my 3950x
