From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 16:00:43 +0000
Message-ID: <152733.r841982949@nixpkgs.nixlore.dev>
In-Reply-To: <152733@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#pullrequestreview-841982949
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built it and it fails like this
```
Traceback (most recent call last):

  File "/nix/store/m0qlqgs6gxgbpaq4n8d6mvw6pwj9yip2-soundconverter-4.0.3/bin/..soundconverter-wrapped-wrapped", line 34, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
I'll check which python dependency is missing
