From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.json-stream: 1.5.1 -> 2.1.1
Date: Mon, 13 Mar 2023 13:59:05 +0000
Message-ID: <210141.r1337122774@nixpkgs.nixlore.dev>
In-Reply-To: <210141@nixpkgs.nixlore.dev>
References: <210141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210141#pullrequestreview-1337122774
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
...ew/pr-210141-5/results/python311Packages.json-stream/lib/python3.11/site-packages]$ python
Python 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import json_stream
>>> def some_iterator():
...     yield b'{"some":'
...     yield b' "JSON"}'
... 
>>> data = json_stream.load(some_iterator())
>>> assert data['some'] == "JSON"
````

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
