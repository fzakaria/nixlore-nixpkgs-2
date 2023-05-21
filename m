From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.10.4 -> 8.10.6
Date: Sun, 21 May 2023 02:21:42 +0000
Message-ID: <232718.c1556065832@nixpkgs.nixlore.dev>
In-Reply-To: <232718@nixpkgs.nixlore.dev>
References: <232718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232718#issuecomment-1556065832
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be an upstream issue: https://1password.community/discussion/comment/624011/#Comment_624011
> 
> EDIT: If you don't want to rebuild, you can also
> 
> ```
> unset NIXOS_OZONE_WL
> 1password
> ```

Thanks for pointing out, sometimes it's the overflow of information's/sources to look at to miss something obvious :v:

https://1password.community/discussion/comment/661660/#Comment_661660
As I agree with that comment, should we remove the NIXOS_OZONE_WL handling until fixed?
