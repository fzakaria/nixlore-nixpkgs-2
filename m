From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Thu, 12 Jan 2023 20:56:43 +0000
Message-ID: <170466.c1380985366@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1380985366
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting following error while trying to build it with nixpkgs-review
```
error: undefined variable 'src'

       at /home/onny/.cache/nixpkgs-review/pr-170466/nixpkgs/pkgs/applications/plasma-mobile/tokodon.nix:55:16:

           54|     description = "A Mastodon client for Plasma and Plasma Mobile";
           55|     homepage = src.meta.homepage;
             |                ^
           56|     license = licenses.gpl3Plus;

       … while evaluating the attribute 'homepage'
```
