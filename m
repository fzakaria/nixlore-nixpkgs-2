From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add commonServerConfig option
Date: Fri, 21 Jul 2023 01:19:02 +0000
Message-ID: <240429.c1644858969@nixpkgs.nixlore.dev>
In-Reply-To: <240429@nixpkgs.nixlore.dev>
References: <240429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240429#issuecomment-1644858969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, but if you know what you are doing: we should rather consider discussing how to make the NGINX module extensible for power users rather than having all power users keeping go at it.

The only option that comes straight into mind is to convert it to freeform settings but based on my experience with the rather picky and slightly rusty config parser is nginx that will not be that easy.

> Otherwise, it will just become increasingly inscrutable without proper planification and discussion on how to make it grow

That sounds like RFC level planning and after the last few ones that went nowhere after closing to one year, I am not interested in that.

> you were not interested into the maintenance of NGINX, so I don't think it's responsible you just add stuff without caring about the long run.

Somewhat but not so much to majorly refactor it because it will break and debugging won't be easy.

> This is generic in the subsets of virtualHosts you want to reach, you can have a special string to have the subset := all virtual hosts.

Do we have something similar anywhere else? I can't think of something right now. Maybe we should just convert everything under virtualHost into freeform? Maybe that is more manageable?
