From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.yq: remove, move to yq package
Date: Thu, 28 Oct 2021 13:57:29 +0000
Message-ID: <143366.c953871238@nixpkgs.nixlore.dev>
In-Reply-To: <143366@nixpkgs.nixlore.dev>
References: <143366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143366#issuecomment-953871238
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. To be very pedantic, this lacks `runHook {pre,post}InstallCheck`, but probably no one ever used them.

It's also about setup hooks which can add to these hooks and general good practice. That said, I'd rather see this mechanism migrate to something that doesn't remove the hook invocations by default.
