From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 15:38:55 +0000
Message-ID: <243448.c2102912918@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102912918
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant unsustainable in a sense that constant effort is required for the package to work. If flutter team decides to change, how the build works there is a chance you will need to fix it again.

Yeah that's a big downside and why we should minimize the amount of patches we add to the flutter package and upstream whatever we can.

> > Android as well
> 
> I attempted that as well. I got it to build, but the apk wasn't reproducible. Did you manage to solve this?

Support it being worked at here https://github.com/NixOS/nixpkgs/pull/307983

I barely tested it but it seems flutter only needs to fetch gradle files(so `buildFlutterApplication` will have to fetch it instead) and then it should be able to able to build apk just fine.

(this is getting off topic tho lol)
