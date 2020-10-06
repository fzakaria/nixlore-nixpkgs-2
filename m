From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule: 2.3.2 -> unstable-20201006
Date: Tue, 06 Oct 2020 21:33:34 +0000
Message-ID: <99893.rc500609046@nixpkgs.nixlore.dev>
In-Reply-To: <99893.rc500553785@nixpkgs.nixlore.dev>
References: <99893@nixpkgs.nixlore.dev> <99893.rc500553785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99893#discussion_r500609046
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/amule/default.nix b/pkgs/tools/networking/p2p/amule/default.nix
> @@ -15,23 +15,10 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "amule-project";
>      repo = "amule";
> -    rev = version;

> If its not that easy, I wouldn't put too much work into it either though. Then an update is fine as well.

i just learnt about this with the other diff on gmrender-resurrect ;)

> If its not that easy, I wouldn't put too much work into it either though. Then an update is fine as well.

but here it's not that easy indeed, the patch does not apply easily.
```
...
Hunk #1 FAILED at 33.
...
```

An update it is then ;)
