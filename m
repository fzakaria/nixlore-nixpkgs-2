From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curtail: init at 1.3.0
Date: Tue, 17 May 2022 14:55:21 +0000
Message-ID: <173397.c1128974848@nixpkgs.nixlore.dev>
In-Reply-To: <173397@nixpkgs.nixlore.dev>
References: <173397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173397#issuecomment-1128974848
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I totally forgot the meta part! And the version. Thanks.
As for the strictDeps thing, I tested it, it is 100% necessary. gobject-introspection is also responsible for blocking cross-building.
Why did you remove the duplicate dependencies? I was told dependencies that fit in both categories should go in both.
Also, I’m not sure if gtk3 is a native build input or not. It probably isn’t executed during the build…

I can’t apply the patch, both `git apply` and piping the patch to `patch` fail.
