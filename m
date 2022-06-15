From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Use Git 2.35.x to avoid bug in 2.36.1
Date: Wed, 15 Jun 2022 17:07:15 +0000
Message-ID: <177776.r1007851355@nixpkgs.nixlore.dev>
In-Reply-To: <177776@nixpkgs.nixlore.dev>
References: <177776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177776#pullrequestreview-1007851355
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Deployed on x86_64 for manual testing.

While I wasn't affected by this bug myself (yet), I am still able to git pull git push with the downgraded git version.

EDIT 2022-06-23:
The bug just got triggered on my Gitlab instance. Applying this patch resolved the issue. Thanks!

Reviewed-by: yayayayaka <yayayayaka@users.noreply.github.com>
