From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Wed, 23 Aug 2023 09:55:44 +0000
Message-ID: <250344.rc1302778983@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1301625751@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1301625751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1302778983
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,49 @@
> [...]
> +
> +Maintainers that have become inactive on a given package can be removed. This
> +helps us keep an accurate view of what parts of nixpkgs are well maintained or
> +not.
> +
> +The inactivity measure is currently not strictly enforced. We would typically
> +look at it if we notice that the author hasn't reacted to package-related
> +notifications for more than 3 months.

Removing a maintainer requires making a PR so that that person would be notified. But I'll add a paragraph for that.

I still think the test should be per package. Some people are active in some areas of nixpkgs, and have abandoned other parts that they don't care about anymore.

Worst case you can react on the removal PR.
