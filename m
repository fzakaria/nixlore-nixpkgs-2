From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 1.2.0 -> 1.2.1
Date: Tue, 21 Sep 2021 09:11:31 +0000
Message-ID: <138781.c923788130@nixpkgs.nixlore.dev>
In-Reply-To: <138781@nixpkgs.nixlore.dev>
References: <138781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138781#issuecomment-923788130
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Change looks good to me. The `ldflags` no longer set the version. Not sure if that's a new issue.

It looks like it is something we missed in the 1.1.0 release: https://github.com/sigstore/cosign/commit/f83218b01472c43ba313c09166381e107b08598d

I updated the PR to take it into account.
