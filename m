From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for building sd-image with a FS other than Ext4
Date: Wed, 04 Oct 2023 15:13:35 +0000
Message-ID: <252868.c1747098593@nixpkgs.nixlore.dev>
In-Reply-To: <252868@nixpkgs.nixlore.dev>
References: <252868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252868#issuecomment-1747098593
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion users of such functionality should be able to expect that nixpkgs does not break their stuff all the time just because someone is making a change in the same area of the code without considering their usage, no matter if they access the provided functionality by setting an attribute or by passing a derivation to a function.

I think it would be easier to work in something like this in a fork or in an independent project. It can still be used by the community that way.

For something like this to land in nixpkgs I guess it would probably not only need to add one specific feature but improve the quality of the code so that the result is easier to maintain then what we have now.
