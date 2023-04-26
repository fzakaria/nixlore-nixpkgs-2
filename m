From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1: init at 12.1.1; cudnn: don't break cudaPackages
Date: Wed, 26 Apr 2023 22:20:36 +0000
Message-ID: <227962.c1524112676@nixpkgs.nixlore.dev>
In-Reply-To: <227962@nixpkgs.nixlore.dev>
References: <227962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227962#issuecomment-1524112676
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FYI it looks like this requires the nvidia_x11_latest geforce driver, I checked the tesla driver releases and there hasn't been one for the 530 branch yet
> 
> Hm, idk if there's anything we should do

Looks like I read the release notes wrong and the production driver should work:
- The latest `tesla` driver is `525.105.17`, which is above the minimum required driver version for `12.1.x`
- The development driver bundled with the toolkit is `530.30.02`, which is the beta geforce driver from 2 months ago.
- The `nvidia_x11_production` driver is `525.116.03`
- The `nvidia_x11` driver is `530.41.03`
