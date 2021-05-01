From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 7.0.0 -> 7.2.0
Date: Sat, 01 May 2021 07:46:03 +0000
Message-ID: <120819.c830573291@nixpkgs.nixlore.dev>
In-Reply-To: <120819@nixpkgs.nixlore.dev>
References: <120819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120819#issuecomment-830573291
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you splitting these up into three commits?
> 
> ```
> libvirt: 7.0.0 -> 7.2.0
> python3Packages.libvirt: 7.0.0 -> 7.2.0
> perlPackages.libvirt: 7.0.0 -> 7.2.0
> ```
> 
> although related, they target different ecosystems.

I could do that, but the commits won't even evaluate/build individually due to version checks. If that's not an issue and splitting commits by ecosystem is a good practice, sure, I'll do it.
