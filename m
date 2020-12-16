From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Wed, 16 Dec 2020 17:40:26 +0000
Message-ID: <107017.c746703777@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-746703777
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebuilt my system and I now got to the point where my configuration.nix / flake is exactly the same as when I opened this issue, but it went through without a hitch now and I got the cached amdvlk (normal and 32-bit):
```
$ nix-store --query --requisites /run/current-system | grep amdvlk
/nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6
/nix/store/30wz8jgapx082mc2hyfcd6ajx5780118-amdvlk-2020.Q4.6
```
A bit scary to be honest...
