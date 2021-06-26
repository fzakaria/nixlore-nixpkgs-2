From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Sat, 26 Jun 2021 19:28:15 +0000
Message-ID: <125308.c869050762@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-869050762
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, you can already do this:
> 
> ```nix
> wrapOBS.override { obs-studio = your-custom-obs-studio; } { plugins = [ obs-studio-plugins.wlrobs ]; }
> ```

Looks good, I'll do a couple more quick tests then pop in the PR

![image](https://user-images.githubusercontent.com/9866621/123523676-07071600-d6bd-11eb-809e-0c829f78de3d.png)
