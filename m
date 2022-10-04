From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.wxPython_4_1 fails to build
Date: Tue, 04 Oct 2022 11:08:21 +0000
Message-ID: <194354.c1266782828@nixpkgs.nixlore.dev>
In-Reply-To: <194354@nixpkgs.nixlore.dev>
References: <194354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194354#issuecomment-1266782828
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer fixing the package rather than marking it broken (#193811).

Ideally packages should be marked broken (while are broken) to **avoid false positives** in upstream builds.
Anyone fixing it can remove the broken mark.
There is no gain from delaying marking broken a package that is **known to be broken** already.
