From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nano: replace with script using GNU expect
Date: Thu, 24 Feb 2022 20:27:50 +0000
Message-ID: <161707.c1050234465@nixpkgs.nixlore.dev>
In-Reply-To: <161707@nixpkgs.nixlore.dev>
References: <161707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161707#issuecomment-1050234465
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working/67101108#67101108](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working/67101108#67101108)
> 
> > MacOS doesn't support shebangs pointing at scripts -- this causes an Exec format error...

I suppose I'll just sidestep the shebang issue by calling `expect` directly. Would you care to try again?
