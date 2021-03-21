From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update: 6.3 -> 6.4
Date: Sun, 21 Mar 2021 19:45:03 +0000
Message-ID: <117120.c803648400@nixpkgs.nixlore.dev>
In-Reply-To: <117120@nixpkgs.nixlore.dev>
References: <117120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117120#issuecomment-803648400
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops, I meant the build will be alright, but I don't think we should have the default changed then.
> Or should this function parameter interact with the setting in the build in a different away?

Yes, the default shouldn't be changed here. The only configurations affected by this change would be the minimal unstable/staging builds, since the all the non-minimal configurations already have `mingwSupport` set to `true`. I don't think we want to enable `mingwSupport` on the minimal builds though because it's not a build requirement.
