From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Sun, 23 Aug 2020 03:39:38 +0000
Message-ID: <96051.c678725026@nixpkgs.nixlore.dev>
In-Reply-To: <96051@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#issuecomment-678725026
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to draft since running the executable fails due to the following error. Package author has been contacted and I'll await new release on PyPI.
```
Updating unsupported.txt from server.
Traceback (most recent call last):
  File "/nix/store/7ggvgdx5v6nqqhf4nj197s5df2hmbi02-swaglyrics-1.2.0/bin/.swaglyrics-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/7ggvgdx5v6nqqhf4nj197s5df2hmbi02-swaglyrics-1.2.0/lib/python3.8/site-packages/swaglyrics/__main__.py", line 119, in main
    unsupported_precheck(args.update_check)
  File "/nix/store/7ggvgdx5v6nqqhf4nj197s5df2hmbi02-swaglyrics-1.2.0/lib/python3.8/site-packages/swaglyrics/__main__.py", line 40, in unsupported_precheck
    with open(unsupported_txt, 'w', encoding='utf-8') as f:
OSError: [Errno 30] Read-only file system: '/nix/store/7ggvgdx5v6nqqhf4nj197s5df2hmbi02-swaglyrics-1.2.0/lib/python3.8/site-packages/swaglyrics/unsupported.txt'
```
