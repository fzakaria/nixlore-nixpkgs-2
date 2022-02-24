From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Thu, 24 Feb 2022 07:08:01 +0000
Message-ID: <161003.c1049556203@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1049556203
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Latest push has some bug fixes:
> 
>     * Fix scalable icons, which were using an empty/missing variable (should be `${sharePath}` not `${themePath}`);
> 
>     * Properly determine whether a directory has icons to compile; and
> 
>     * Create an empty icon when there are no icon theme icons found.

Latest code looks good to me!
