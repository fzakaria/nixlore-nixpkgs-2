From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Sat, 21 Oct 2023 17:48:27 +0000
Message-ID: <259224.c1773876327@nixpkgs.nixlore.dev>
In-Reply-To: <259224@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#issuecomment-1773876327
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please, keep the comments in the code. They may help future maintainers/users of the package.

I removed this comment:
```
# while we can definitely do cat $out/foo <_EOF for smaller files, it's a lot easier to deal with this outside if/when complexity increases
```
because it only makes sense in the context of my earlier file.

And I removed this comment:
```
  # makeWrapper is *technically* not needed as `buildPythonApplication` brings it in but this is
  # more explicit which makes it easier to grok (IMHO)
```
because it's useful to me, but I don't think is needed for future maintainers. Other than that I've kept any comment which could potentially be of benefit to any future maintainer.
