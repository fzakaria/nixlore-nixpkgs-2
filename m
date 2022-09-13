From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] schildichat-{web,desktop}: 1.10.12-sc.1 -> 1.11.4-sc.1
Date: Tue, 13 Sep 2022 07:20:12 +0000
Message-ID: <190935.c1245002334@nixpkgs.nixlore.dev>
In-Reply-To: <190935@nixpkgs.nixlore.dev>
References: <190935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190935#issuecomment-1245002334
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this fix! Could you change `meta = {` to `meta = with lib; {` and remove the `lib`-prefixes below? Otherwise looks good to me.
Not sure about 
```
   export VERSION=${version}
    node_modules/.bin/webpack --progress --mode production
    yarn build:res --offline
    yarn build:module_system --offline
    yarn build:bundle --offline
```
But I guess that's okay :)
