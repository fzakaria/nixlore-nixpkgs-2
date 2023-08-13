From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Sun, 13 Aug 2023 16:44:25 +0000
Message-ID: <248581.c1676408989@nixpkgs.nixlore.dev>
In-Reply-To: <248581@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1676408989
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made all the changes.

Note that I also split the package into "out" and "lib", since lib is kinda big for nothing when you only want the bin.

@qbit I have no idea why your build failed. Could you try to update your nixpkgs in case it helps like in this case https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1676194585
