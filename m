From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempting to build Iosevka Sparkle results in monospace (should be proportional)
Date: Thu, 27 Aug 2020 15:37:03 +0000
Message-ID: <95610.c682026503@nixpkgs.nixlore.dev>
In-Reply-To: <95610@nixpkgs.nixlore.dev>
References: <95610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95610#issuecomment-682026503
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried removing `"type"` but the font is still monospaced.

It's quite likely that my knowledge is out-of-date. At one point, years ago, `type` did what `sp-fixed` does now. At least, I think that's what the options did and do; as you pointed out, there's not much documentation. :sweat_smile: 

I notice that our private build plan parameter doesn't allow settings like this:

```.toml
[buildPlans.iosevka-sparkle.widths.normal]
shape = 576
menu  = 5
css   = "normal"
```

I have a notion that the problem is here.
