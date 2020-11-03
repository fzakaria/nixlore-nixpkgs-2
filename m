From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Tue, 03 Nov 2020 12:51:54 +0000
Message-ID: <101218.c721097385@nixpkgs.nixlore.dev>
In-Reply-To: <101218@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218#issuecomment-721097385
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to cut the scope of this PR and leave the openresolv configuration for now. It ended up to be a much bigger rabbit hole then I initially expected. I would also like to postpone the renaming of `unbound` to `libunbound` to another PR as those are more likely to introduce breakage. I can do one right after this is merged.

Compared the the previous version I now have written the release notes entries. The rendered version can be found at: https://s.rammhold.de/nixos-manual-unbound/release-notes.html#sec-release-21.03-notable-changes

I am including a screenshot of it for the lazy people :)

![rn](https://user-images.githubusercontent.com/638836/97987304-553c7180-1ddb-11eb-92c3-afae7b29b94a.png)

The new `localControlSocketPath` option documentation can be found here: https://s.rammhold.de/nixos-manual-unbound/options.html#opt-services.unbound.localControlSocketPath

![opt](https://user-images.githubusercontent.com/638836/97987415-8a48c400-1ddb-11eb-8200-7d2c0913b4ae.png)


I am marking this as ready for review and would appreciate any feedback.
