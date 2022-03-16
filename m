From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Wed, 16 Mar 2022 17:09:32 +0000
Message-ID: <155044.c1069366167@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1069366167
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this issue is not solved and seems intermittent. Most of the times `xfig` doesn't find the fonts and sometimes it does. I've attached a screenshot to show the problem. The upper test next to the arrow is 10pt, the bottom one 30pt. This happens both with PS as well as LaTeX fonts.

![xfig-font-problem](https://user-images.githubusercontent.com/7670450/158647400-b45096fc-5bda-4710-aa63-9c5ecbca1202.png)
