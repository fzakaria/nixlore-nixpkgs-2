From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-glcapture not multiarch
Date: Sat, 24 Sep 2022 04:53:10 +0000
Message-ID: <185274.c1256859446@nixpkgs.nixlore.dev>
In-Reply-To: <185274@nixpkgs.nixlore.dev>
References: <185274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185274#issuecomment-1256859446
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a solution to this, but I didn't like it. The problem is, unlike other OS's we don't have a lib32 directory, so we have to rename the files or something to get it to work correctly.
