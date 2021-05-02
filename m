From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 2020-06-19 -> 2020-10-08
Date: Sun, 02 May 2021 20:43:44 +0000
Message-ID: <121522.c830869002@nixpkgs.nixlore.dev>
In-Reply-To: <121522@nixpkgs.nixlore.dev>
References: <121522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121522#issuecomment-830869002
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > added all package versions that were missing during nix-build to manual_deps.txt until the build succeeded. Was that right?
> 
> Yep, that sounds good. It would be good to also remove older versions of things in `manual_deps.txt` that aren't needed to build anymore, but not crucial.
> 
> If you tested it and it works then LGTM, thanks!

Thanks! Do you know a good way to do so? Then I could just do that.

What do you think about including the `pre`/`post`-hooks mentioned by the bot? If those make sense for the package I could just add them as well.
