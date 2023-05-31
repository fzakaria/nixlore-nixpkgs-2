From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: fix build with newer clang
Date: Wed, 31 May 2023 17:27:00 +0000
Message-ID: <234117.c1570627623@nixpkgs.nixlore.dev>
In-Reply-To: <234117@nixpkgs.nixlore.dev>
References: <234117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234117#issuecomment-1570627623
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ll keep that in mind for the next round of PRs fixing other breakage, but shouldn’t the commit be linked back to the PR by GitHub?

Yes, but that link isn't part of the Git repository (information that could get lost, etc.) and then one has to invest extra time for looking everything up via GitHub - which is very inconvenient for Git power users.

> It fails with the following errors, which the additional flag suppresses.

Thanks :)
Strange that the `-Wno-error` flag doesn't seem to apply here...
