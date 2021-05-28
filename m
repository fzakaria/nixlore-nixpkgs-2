From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ytmusicapi: 0.17.1 -> 0.17.3
Date: Fri, 28 May 2021 10:23:45 +0000
Message-ID: <124118.r671156328@nixpkgs.nixlore.dev>
In-Reply-To: <124118@nixpkgs.nixlore.dev>
References: <124118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124118#pullrequestreview-671156328
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124118#issuecomment-850313248)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-124118/results/python38Packages.ytmusicapi/lib/python3.8/site-packages]$ python
Python 3.8.9 (default, Apr  2 2021, 11:20:07) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from ytmusicapi import YTMusic
>>> ytmusic = YTMusic()
>>> YTMusic.setup()
Please paste the request headers from Firefox and press Ctrl-D to continue:
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/f7hqrpygmprph3xyyna9gyd1nsc0r18z-python3.8-ytmusicapi-0.17.3/lib/python3.8/site-packages/ytmusicapi/ytmusic.py", line 155, in setup
    return setup(filepath, headers_raw)
  File "/nix/store/f7hqrpygmprph3xyyna9gyd1nsc0r18z-python3.8-ytmusicapi-0.17.3/lib/python3.8/site-packages/ytmusicapi/setup.py", line 35, in setup
    raise Exception(
Exception: The following entries are missing in your headers: x-goog-authuser, cookie. Please try a different request (such as /browse) and make sure you are logged in.      
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
