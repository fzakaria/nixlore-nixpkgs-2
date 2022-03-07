From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spark: init 3.2.1 and test on aarch64-linux
Date: Mon, 07 Mar 2022 15:01:48 +0000
Message-ID: <160075.c1060781841@nixpkgs.nixlore.dev>
In-Reply-To: <160075@nixpkgs.nixlore.dev>
References: <160075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160075#issuecomment-1060781841
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice  @offlinehacker @kamilchm @illustris

Would you mind taking a look? Briefly: I factored out the `fetchzip` logic and added the 3.2.1 release. In `all-packages.nix` I made `spark3` continue to alias the 3.1.2 release. Testing is now also done on `aarch64-linux`.
