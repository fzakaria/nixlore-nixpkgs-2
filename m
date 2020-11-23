From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_78 fails to build on staging
Date: Mon, 23 Nov 2020 15:43:56 +0000
Message-ID: <104483.c732242065@nixpkgs.nixlore.dev>
In-Reply-To: <104483@nixpkgs.nixlore.dev>
References: <104483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104483#issuecomment-732242065
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If cross-compilation still works what was the point of the actual patch?
Wasn't that also just added for cross compilation support?

Yes, what I meant is that my revert now fixes the original commit so spidermonkey builds, while not breaking cross-compilation.
