From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.yq: remove, move to yq package
Date: Thu, 28 Oct 2021 13:11:51 +0000
Message-ID: <143366.r791845245@nixpkgs.nixlore.dev>
In-Reply-To: <143366@nixpkgs.nixlore.dev>
References: <143366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143366#pullrequestreview-791845245
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. To be very pedantic, this lacks `runHook {pre,post}InstallCheck`, but probably no one ever used them.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
