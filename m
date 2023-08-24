From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 3.28.3 -> 3.32.2
Date: Thu, 24 Aug 2023 21:13:54 +0000
Message-ID: <250717.c1692419439@nixpkgs.nixlore.dev>
In-Reply-To: <250717@nixpkgs.nixlore.dev>
References: <250717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250717#issuecomment-1692419439
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was not sure setting variable like this is a good idea. What do you think ?
> 
> ```
>   preBuild = ''
>     export QT_QPA_PLATFORM_PLUGIN_PATH=${qtbase.bin}/lib/qt-${qtbase.version}/plugins/platforms
>   '';
> ```

I am not sure if it is the best solution, but it seems plausible to me to make it work consistently. Just grepping there are a few other packages that use the same trick.
