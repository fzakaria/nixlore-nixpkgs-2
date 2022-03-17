From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudnn: 8.3.0 -> 8.3.2
Date: Thu, 17 Mar 2022 11:32:25 +0000
Message-ID: <164338.c1070817782@nixpkgs.nixlore.dev>
In-Reply-To: <164338@nixpkgs.nixlore.dev>
References: <164338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164338#issuecomment-1070817782
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs also packages `cudatoolkit-11.6`. Archlinux allows installing `cudnn-8.3.2` with it and it seems to work there: 

> https://archlinux.org/packages/community/x86_64/cudnn/
> Dependencies (1)
>    [cuda](https://archlinux.org/packages/community/x86_64/cuda/)>=11.5

Which attribute should the users of `cudatoolkit-11.6` use for `cudnn`?
