From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam / gtk+3 broken on master
Date: Thu, 08 Apr 2021 07:43:18 +0000
Message-ID: <118155.c815532727@nixpkgs.nixlore.dev>
In-Reply-To: <118155@nixpkgs.nixlore.dev>
References: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155#issuecomment-815532727
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if there is a nice nix(pkgs) way to pick a range of commits as patches?

probably not, it may be easier to generate the patch from the repo itself, then just add the patch
```
patches = [
  ./fix-build.patch
];
```
