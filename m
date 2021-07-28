From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Iosevka overrides leads to NPM errors.
Date: Wed, 28 Jul 2021 10:52:44 +0000
Message-ID: <127542.c888213737@nixpkgs.nixlore.dev>
In-Reply-To: <127542@nixpkgs.nixlore.dev>
References: <127542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127542#issuecomment-888213737
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this same issue.

Updating my configuration did the trick! Two of my settings were renamed: 

* `variants.design.d` from `toothless-corner` to `toothless-corner-serifless`
* `variants.design.asterisk` from `low` to `hex-low` (well technically there's just more options for that grapheme now)

I'm extremely annoyed with how frequently the iosevka developers break their build process but I guess there's not really anything we can do about that in NixOS.
