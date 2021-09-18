From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] linuxPackages.bcc: fix build
Date: Sat, 18 Sep 2021 22:31:39 +0000
Message-ID: <138465.c922382936@nixpkgs.nixlore.dev>
In-Reply-To: <138465@nixpkgs.nixlore.dev>
References: <138465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138465#issuecomment-922382936
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that all sounds reasonable to me, I'd welcome a more principled fix. If we do decide bumping glibc's linux headers is the best solution, it would rebuild the universe and require a lot of testing, so I think we'd still want to merge this in the interim.
