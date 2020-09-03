From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TBB uses @rpath on macOS
Date: Thu, 03 Sep 2020 18:21:18 +0000
Message-ID: <97014.c686667195@nixpkgs.nixlore.dev>
In-Reply-To: <97014@nixpkgs.nixlore.dev>
References: <97014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97014#issuecomment-686667195
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does adding `fixDarwinDylibNames` to `nativeBuildInputs` of TBB fix this?
