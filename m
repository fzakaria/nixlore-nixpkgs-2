From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Json Query-All fails on MacOS
Date: Wed, 21 Oct 2020 18:16:15 +0000
Message-ID: <101094.c713771483@nixpkgs.nixlore.dev>
In-Reply-To: <101094@nixpkgs.nixlore.dev>
References: <101094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101094#issuecomment-713771483
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay @vcunat , I read the Issue and the related discourse thread, but I'm still not sure what you mean.

Changing the `-f` url to (what I believe is) the updated format still fails with the same error
```
nix-env -qa --json -f https://github.com/NixOS/nixpkgs/archive/e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz > ~/Desktop/testJson.json 
```
Is this^ pointing to a deprecated repository/url too? @marsam  (e.g. is it the hash/commit thats deprecated or just the `nixpkgs-channels` part)
