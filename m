From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git not found when trying to upgrade pubs
Date: Fri, 21 Aug 2020 10:52:22 +0000
Message-ID: <94663.c678230653@nixpkgs.nixlore.dev>
In-Reply-To: <94663@nixpkgs.nixlore.dev>
References: <94663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94663#issuecomment-678230653
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing failing tests when packaging things in nixpkgs is generally ok[1], as long as we have good reason to think that the tests are invalid (i.e. that they are failing because they are making incorrect assumptions, rather than because the package we're building is broken.). Just add a comment to the package next to your fix with a link to your upstream issue, so others know why you did it and when it is no longer required.

[1] Some packages in nixpkgs just skip their entire test suite with `dontCheck = true;`.
