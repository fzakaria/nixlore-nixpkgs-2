From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mesa: 20.3.5 -> 21.0.1
Date: Sat, 13 Feb 2021 16:59:18 +0000
Message-ID: <109319.c778645391@nixpkgs.nixlore.dev>
In-Reply-To: <109319@nixpkgs.nixlore.dev>
References: <109319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109319#issuecomment-778645391
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos sorry to bother here, I'm trying to build the latest master as I'm interested in trying out

@gvolpe sorry for having to say it but tbh this is pretty much completely off-topic here :o
Please try to use other channels/platforms for such things: https://nixos.org/community.html
(Note: I'll hide the comments as off-topic because IMO they only distract from / hijack this PR.)

As for your build errors: Just do the same as in this PR (s. diff), i.e.:
```
    "-Dosmesa=${boolToString enableOSMesa}" # used by wine
    "-Dmicrosoft-clc=disabled" # TODO: Auto-feature that requires cmake and llvmPackages.clang
```

It should work then ;)

**Edit:** I marked all 4 comments (including my own) as off-topic but someone else deleted @gvolpe's 3 comments (in case anyone is confused by this comment).
