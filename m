From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rPackages.R_cache: fix build
Date: Fri, 09 Jul 2021 14:05:22 +0000
Message-ID: <129746.c877214537@nixpkgs.nixlore.dev>
In-Reply-To: <129746@nixpkgs.nixlore.dev>
References: <129746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129746#issuecomment-877214537
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 That works too. Rather than an ad-hoc fix for this specific package I've extended `r-modules` to more easily fix this for other packages in the future, too. If this looks good we can squash and merge.
