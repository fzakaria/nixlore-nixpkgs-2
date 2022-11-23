From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Wed, 23 Nov 2022 19:32:35 +0000
Message-ID: <202572.c1325566082@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1325566082
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the alternative to `python-language-server` then? I use it personally, for example.
> 
> And as for `baget`: is there any work done on the upstream to migrate it? Or should we remove the package as the upstream is not maintained?
> 
> I remember @IvarWithoutBones attempted to add a warning for .NET 5 in #175354 but it could not be merged, since throwing warnings caused ofborg to fail.

About `python-language-server` I don't see any alternatives, but I see it as a risk to keep any packages that still depend on .NET 3.1 as there might be security vulnerabilities in them.

As for `baget`, there's a PR (loic-sharma/BaGet#717) open for over 10 months with no signs of being merged. It seems the maintainer hasn't been very active as of recently so I don't think we should bet on it being merged soon.
