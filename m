From: "jcpetruzza" <jcpetruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune: rework plugin support
Date: Fri, 18 Sep 2020 17:09:48 +0000
Message-ID: <91792.c694982908@nixpkgs.nixlore.dev>
In-Reply-To: <91792@nixpkgs.nixlore.dev>
References: <91792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91792#issuecomment-694982908
X-GitHub-Login: jcpetruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it'd be good to get this merged; it's been on my TODO list for a while, sorry! I'll be afk for the next two weeks, happy to look into it after that!

Notice that https://github.com/nix-community/home-manager/pull/1356 recently added support for kakoune plugins (so this now works via home-manager) but it requires `kakaoune-unwrapped` to work, so removing it will require some coordination.

I still think we should deprecate it, and use `kakoune` for plain kak, it's the most obvious name. Using `kakoune-with-plugins` makes it more easy to discover. We can probably make it so that `kakoune.plugins [...]` also works, to make all backwards compatible.
