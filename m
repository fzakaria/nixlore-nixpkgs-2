From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempting to build Iosevka Sparkle results in monospace (should be proportional)
Date: Mon, 17 Aug 2020 18:37:10 +0000
Message-ID: <95610.c675043967@nixpkgs.nixlore.dev>
In-Reply-To: <95610@nixpkgs.nixlore.dev>
References: <95610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95610#issuecomment-675043967
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find much documentation on how the proportional variants of Iosevka should be built. `design = [ "type" ... ]` comes from [the build-plans.toml in the Iosveka repo](https://github.com/be5invis/Iosevka/blob/master/build-plans.toml), where it is specified only for the proportional variants.

I tried removing `"type"` but the font is still monospaced.
