From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Thu, 16 Jun 2022 16:23:36 +0000
Message-ID: <176819.c1157873362@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1157873362
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fastfetch dynamically loads needed libraries if they are available.
> 
> These extra modules will likely not work. Have you tested any of these extra modules? Is the plan to just not provide these modules and leave it up to people to override fastfetch as necessary?



> That sounds definitely like it would need patching.

@06kellyjac @SuperSandro2000 I checked the code, it seems to be using `dlopen` without hardcoded paths. If I understood it correctly, dlopen should automatically handle this? Also I tried it on my system and it seemed to work properly without any patching.
