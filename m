From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scenic-view: use jdk11
Date: Mon, 29 Aug 2022 16:40:42 +0000
Message-ID: <179587.c1230559365@nixpkgs.nixlore.dev>
In-Reply-To: <179587@nixpkgs.nixlore.dev>
References: <179587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179587#issuecomment-1230559365
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for testing.

> During building I recognized that jdk11 and jdk17 is downloaded. I guess gradle default to jdk17. Maybe it would be useful to build with jdk11 as well.

That would mean either using gradle_6 or overriding gradle with a different jdk which since this is a development tool many users will already have installed. If there is some policy/concensus that build tools should use the same language version as their own runtime or a specific one for jdk/gradle I can change it but IMO it is cleaner to only override to older versions where it is absolutely necessary.

 Otherwise I think this could be merged.
