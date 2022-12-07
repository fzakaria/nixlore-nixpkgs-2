From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.7.6 -> 2.7.7, 3.0.4 -> 3.0.5, 3.1.2 -> 3.1.3
Date: Wed, 07 Dec 2022 16:40:26 +0000
Message-ID: <202772.c1341252896@nixpkgs.nixlore.dev>
In-Reply-To: <202772@nixpkgs.nixlore.dev>
References: <202772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202772#issuecomment-1341252896
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the patches from `skaes/rvm-patchsets` are what need to be updated. It's a pretty simple update. I'm not qualified to say if its better to use the railsExpress patches or not.  The "openssl-dir-option" patch appeared to be required to build ruby on NixOS but that patch is not needed anymore.

I'm not sure if I have enough background in ruby to know how to fix the 3.1.3 build issue. If we want to update 2.7.x and 3.0.x in a separate PR, I'd be happy to provide that.
