From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-01-05
Date: Thu, 05 Jan 2023 18:59:08 +0000
Message-ID: <209180.c1372611787@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180#issuecomment-1372611787
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the workflow isn't even checking out the right commit? https://github.com/NixOS/nixpkgs/actions/runs/3849505975/jobs/6558632218#step:2:549

I wonder what e3117f1c587cbc4550752363ef1bdf4fac046729 is. Maybe GitHub just needs some time to update `refs/pull/<this PR>/merge` because of the large number of commits?

@wegank, oh it's also broken on master? I'll make another PR then. https://github.com/NixOS/nixpkgs/pull/209199
