From: "olafklingt" <olafklingt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rime: support custom data dir from environment variable for nixos and nix specially
Date: Mon, 25 Apr 2022 11:07:27 +0000
Message-ID: <167032.c1108426733@nixpkgs.nixlore.dev>
In-Reply-To: <167032@nixpkgs.nixlore.dev>
References: <167032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167032#issuecomment-1108426733
X-GitHub-Login: olafklingt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry unfortunately i have problems to setup your patch after the change. 
for yesterdays version I needed to use this in my .bashrc:
```
export GTK_IM_MODULE=fcitx5
export XMODIFIERS=@im=fcitx5
export QT_IM_Module=fcitx5
```
but it worked 
the new version I tested with and without environment variables in .bashrc but rime appears to be not available.


how do you setup fcifx5 with rime?
