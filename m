From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: Remove version 0.7 and 1.1
Date: Tue, 15 Sep 2020 06:14:25 +0000
Message-ID: <93333.c692490012@nixpkgs.nixlore.dev>
In-Reply-To: <93333@nixpkgs.nixlore.dev>
References: <93333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93333#issuecomment-692490012
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > builds are broken
> 
> IIRC _all_ `julia` builds are broken, due to failing tests. Would it make sense to `doCheck = false` to all of them?

I think regardless if it were building, we would still want to remove EOL versions
