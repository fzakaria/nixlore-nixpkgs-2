From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.10.4 -> 8.10.6
Date: Fri, 19 May 2023 19:15:08 +0000
Message-ID: <232718.c1555120915@nixpkgs.nixlore.dev>
In-Reply-To: <232718@nixpkgs.nixlore.dev>
References: <232718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232718#issuecomment-1555120915
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream issue: https://1password.community/discussion/comment/624011/#Comment_624011

EDIT:
If you don't want to rebuild, you can also
```
unset NIXOS_OZONE_WL
1password
```
