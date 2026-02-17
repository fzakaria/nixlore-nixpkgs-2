From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Tue, 17 Feb 2026 08:12:49 +0000
Message-ID: <126590.c3912983618@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3912983618
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#451031, which has been merged a few months ago, deduplicates paths at the `makeBinaryWrapper` level.
<super>It's still not optimal, `getenv` and `setenv` are still called for every variable added, but it is an improvement.</super>
