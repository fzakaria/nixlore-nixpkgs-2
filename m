From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Sat, 09 Apr 2022 22:06:26 +0000
Message-ID: <167785.c1094131737@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1094131737
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this:
```
programs = {
  firefox = {
    enable = true;
    package = (import <nixpkgs-stable> {}).firefox;
  };
};
```
where nixpkgs-stable is the 21.11-channel. Like @vcunat purposed :)
