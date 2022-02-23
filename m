From: "nan0viol3t" <nan0viol3t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: set PYTHONPATH before launching command
Date: Wed, 23 Feb 2022 22:24:13 +0000
Message-ID: <146290.c1049273146@nixpkgs.nixlore.dev>
In-Reply-To: <146290@nixpkgs.nixlore.dev>
References: <146290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146290#issuecomment-1049273146
X-GitHub-Login: nan0viol3t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

this is still open issue and I have same problem like 4 months later. Is there any solution?
Just seeking resolution as its too much to solve multiple problems being "fresh" to NIX and python.
Checking this:
https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/window-managers/qtile

and see this part inside default.nix
```
 # for `qtile check`, needs `stubtest` and `mypy` commands
    makeWrapperArgs = [
      "--suffix PATH : ${lib.makeBinPath [ mypy ]}"
    ];
```

but I'm not sure how that should be triggered...
Any hint ? I can do some testing (not sure I'm qualified or have skills) but I can try...
