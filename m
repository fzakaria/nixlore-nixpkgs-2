From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drm/amdgpu crashes on suspend in none+xmonad session
Date: Fri, 22 Jan 2021 11:36:11 +0000
Message-ID: <109048.c765340742@nixpkgs.nixlore.dev>
In-Reply-To: <109048@nixpkgs.nixlore.dev>
References: <109048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109048#issuecomment-765340742
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to use 5.10 originally but virtual box does not support it yet.

However I removed vbox dependecy to test that at least. ~The problem is resolved in 5.10 indeed~. I believe the default kernel for nixos is still 5.4.91. I was using 5.4 in past and never had this problem so I think it's a regression in 5.4 line. I'll try to test 5.4 again later. At the moment it seems that ~solution is either to upgrade to 5.10 and forget virtual box~ for some time or to use older kernel and simply use `hibernate` instead of `suspend` as I was doing for past several days.
