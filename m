From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need guidance for fixing dict network dictionary lookup for users properly.
Date: Fri, 08 Jul 2022 08:02:16 +0000
Message-ID: <142363.c1178681620@nixpkgs.nixlore.dev>
In-Reply-To: <142363@nixpkgs.nixlore.dev>
References: <142363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142363#issuecomment-1178681620
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The very quick workaround without having to resort to touching anything in `$HOME`:
```nix
{
  environment.etc = {
    "dict.conf".text = "server dict.org";
  };
}
```      

I've updated the wiki as well.
