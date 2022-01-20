From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest.quorum: Patch test to not run indefinitely
Date: Thu, 20 Jan 2022 19:01:44 +0000
Message-ID: <155904.c1017825400@nixpkgs.nixlore.dev>
In-Reply-To: <155904@nixpkgs.nixlore.dev>
References: <155904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155904#issuecomment-1017825400
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, although I wonder if we should keep this module and program in the first place, since it hasn't been updated since 2020, looking at the source revision.

My biggest concern was Hydra being stuck repeatedly
