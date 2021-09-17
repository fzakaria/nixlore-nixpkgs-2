From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add overwriteWebroot option
Date: Fri, 17 Sep 2021 17:14:47 +0000
Message-ID: <137937.c921954764@nixpkgs.nixlore.dev>
In-Reply-To: <137937@nixpkgs.nixlore.dev>
References: <137937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137937#issuecomment-921954764
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few notes:
> 
>     * Please split this into two commits. These are two technical changes and this makes it a bit easier to review :)
noted

> 
>     * Have you actually checked whether the latest nginx config is fine with all Nextcloud versions we support? I had to revert some changes in here in the past because older, still supported versions broke with that.
That's a good point. It works with nextcloud22 on my server but I didn't try older versions.
