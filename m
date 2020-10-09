From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to override kicad-unstable version
Date: Fri, 09 Oct 2020 02:07:37 +0000
Message-ID: <100045.c705924192@nixpkgs.nixlore.dev>
In-Reply-To: <100045@nixpkgs.nixlore.dev>
References: <100045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100045#issuecomment-705924192
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I like that approach. Thanks for the insight. I ended up going with a similar, but "dumber" solution (see [PR](https://github.com/NixOS/nixpkgs/pull/100066)). I wasn't too eager to mess with version.nix, because that would mean changes to update.sh. The downside of this more limited approach is that I think it means if you want to configure kicad-unstable, you have to override the whole attribute set for it (libraries included).
