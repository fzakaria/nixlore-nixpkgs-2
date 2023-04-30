From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwl
Date: Sun, 30 Apr 2023 10:32:58 +0000
Message-ID: <228706.c1528991385@nixpkgs.nixlore.dev>
In-Reply-To: <228706@nixpkgs.nixlore.dev>
References: <228706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228706#issuecomment-1528991385
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@antoniocorbi greetings, and welcome !

There is certainly a lot of new things/terminologies that will overwhelm almost anybody. I agree that documentation may seem messy, and this is not just because of presence of flakes and non flakes ways of doing things, there are a lot of very different/new concepts at play here.

as for dwl, I just tried on my computer and dwl and sway work without issues

I just disabled all gnome related bits and added to `/etc/nixos/configuration.nix`

```
  programs.sway.enable = true;
```

and added 

```
dwl
dmenu
``` 
to

`environment.systemPackages`


Since, this is most likely not issue with dwl in nixpkgs, I would suggest to move this discussion to https://discourse.nixos.org/.
That way we'll keep github for more specific issues that we may discover.

otherwise, welcome to the journey :-)
