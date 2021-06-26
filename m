From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Sat, 26 Jun 2021 19:17:59 +0000
Message-ID: <125308.c869049608@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-869049608
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'll go with an alternative route for now, leaving it as-is and just fixing the link path but if a way to pass in your own `obs-studio` is added to `wrapOBS` then we can move it fully over

No, you can already do this:

```nix
wrapOBS.override { obs-studio = your-custom-obs-studio; } { plugins = [ obs-studio-plugins.wlrobs ]; }
```
