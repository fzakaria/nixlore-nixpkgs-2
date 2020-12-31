From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/platforms: treat missing cpu version as generic pcBase
Date: Thu, 31 Dec 2020 08:13:22 +0000
Message-ID: <107999.c752883993@nixpkgs.nixlore.dev>
In-Reply-To: <107999@nixpkgs.nixlore.dev>
References: <107999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107999#issuecomment-752883993
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure exactly what this entails, but `kernelArch` isn't set in `pcBase`. I suspect this will prevent building usable kernels.
