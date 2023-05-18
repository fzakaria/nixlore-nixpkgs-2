From: "bd-g" <bd-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-emoji: promises inexistent black-and-white version
Date: Thu, 18 May 2023 19:50:52 +0000
Message-ID: <221181.c1553566482@nixpkgs.nixlore.dev>
In-Reply-To: <221181@nixpkgs.nixlore.dev>
References: <221181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221181#issuecomment-1553566482
X-GitHub-Login: bd-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bd-g they have an API that returns version numbers (and last modified date) here: https://developers.google.com/fonts/docs/developer_api
> 
> e.g. Using the side-bar explorer, "Noto Emoji" currently returns:
> 
> ```
> {
>   "kind": "webfonts#webfontList",
>   "items": [
>     {
>       "family": "Noto Emoji",
>       "variants": [
>         "300",
>         "regular",
>         "500",
>         "600",
>         "700"
>       ],
>       "subsets": [
>         "emoji"
>       ],
>       "version": "v39",
>       "lastModified": "2023-03-21",
>       "files": {
>         "300": "http://fonts.gstatic.com/s/notoemoji/v39/bMrnmSyK7YY-MEu6aWjPDs-ar6uWaGWuob_10jwvS-FGJCMY.ttf",
>         "regular": "http://fonts.gstatic.com/s/notoemoji/v39/bMrnmSyK7YY-MEu6aWjPDs-ar6uWaGWuob-r0jwvS-FGJCMY.ttf",
>         "500": "http://fonts.gstatic.com/s/notoemoji/v39/bMrnmSyK7YY-MEu6aWjPDs-ar6uWaGWuob-Z0jwvS-FGJCMY.ttf",
>         "600": "http://fonts.gstatic.com/s/notoemoji/v39/bMrnmSyK7YY-MEu6aWjPDs-ar6uWaGWuob911TwvS-FGJCMY.ttf",
>         "700": "http://fonts.gstatic.com/s/notoemoji/v39/bMrnmSyK7YY-MEu6aWjPDs-ar6uWaGWuob9M1TwvS-FGJCMY.ttf"
>       },
>       "category": "sans-serif",
>       "kind": "webfonts#webfont",
>       "menu": "http://fonts.gstatic.com/s/notoemoji/v39/bMrnmSyK7YY-MEu6aWjPDs-ar6uWaGWuob-r0gwuQeU.ttf"
>     }
>   ]
> }
> ```
> 
> While "Noto Color Emoji" returns:
> 
> ```
> {
>   "kind": "webfonts#webfontList",
>   "items": [
>     {
>       "family": "Noto Color Emoji",
>       "variants": [
>         "regular"
>       ],
>       "subsets": [
>         "emoji"
>       ],
>       "version": "v24",
>       "lastModified": "2022-09-26",
>       "files": {
>         "regular": "http://fonts.gstatic.com/s/notocoloremoji/v24/Yq6P-KqIXTD0t4D9z1ESnKM3-HpFab5s79iz64w.ttf"
>       },
>       "category": "sans-serif",
>       "kind": "webfonts#webfont",
>       "menu": "http://fonts.gstatic.com/s/notocoloremoji/v24/Yq6P-KqIXTD0t4D9z1ESnKM3-HpFWb9m6w.ttf"
>     }
>   ]
> }
> ```
> 
> Unfortunately, it requires an API key.

Great find - I didn't look hard enough obviously. I'm fairly new to Nix, do we have a standard procedure or any way of getting around the API key? If I wrote my own overlay, is there a resource you can point me to to pass an API key to fetchTarball or something like that?
