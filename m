From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Sat, 26 Jun 2021 19:34:01 +0000
Message-ID: <125308.c869051523@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-869051523
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: looks like the override is working too, it would have wrapped if there was actually an executable called `obs`
I don't have a custom obs that would be noticeably different so I just used `pkg.hello`

```
warning: Git tree '/home/jk/projects/personal/dotfiles-nix' is dirty
error: builder for '/nix/store/c6cs3b7slvpyjsg77ymn6v8dn7smfvgm-wrapped-hello-2.10.drv' failed with exit code 1;
       last 9 log lines:
       >
       > Builder called die: Cannot wrap '/nix/store/hyflfr3xh1b747sfqgjjh8b2xbxy9vld-wrapped-hello-2.10/bin/obs' because it is not an executable file
```
