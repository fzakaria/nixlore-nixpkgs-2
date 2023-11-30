From: "aleeusgr" <aleeusgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Package ... is marked as insecure" messages could be more actionable
Date: Thu, 30 Nov 2023 09:02:04 +0000
Message-ID: <209804.c1833354750@nixpkgs.nixlore.dev>
In-Reply-To: <209804@nixpkgs.nixlore.dev>
References: <209804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209804#issuecomment-1833354750
X-GitHub-Login: aleeusgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @vtechev 

I get references to `home-manager-path`
```shell
10:57 $ nix-store -q --referrers /nix/store/lzsr6hlbjyqihyz3nfrbpazg1a2mg65x-python-2.7.18.6
/nix/store/lzsr6hlbjyqihyz3nfrbpazg1a2mg65x-python-2.7.18.6
...
/nix/store/ab6lv49nxl8gw4xjijhqla1lqcrg73j5-home-manager-path
```

which I could trace to 
```
11:00 $ nix-store -q --referrers /nix/store/ab6lv49nxl8gw4xjijhqla1lqcrg73j5-home-manager-path
/nix/store/fkvwjbfdsv5rkh4532nszyn4jiym7qqi-hm_fontconfigconf.d10hmfonts.conf
```
