From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notion-client: init at 2.0.0
Date: Fri, 30 Dec 2022 21:44:14 +0000
Message-ID: <208390.r1233295299@nixpkgs.nixlore.dev>
In-Reply-To: <208390@nixpkgs.nixlore.dev>
References: <208390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208390#pullrequestreview-1233295299
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/208390#issuecomment-1368097122)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-208390/results/python310Packages.notion-client/lib/python3.10/site-packages]$ python
Python 3.10.9 (main, Dec  6 2022, 18:44:57) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import notion_client
>>> notion = notion_client.Client(auth="123456")
>>> notion.users.list()
[...]
  File "/nix/store/vjjsyi696wmxvkxrqzxzvrskz5v9vbxx-python3.10-notion-client-2.0.0/lib/python3.10/site-packages/notion_client/client.py", line 126, in _parse_response
    raise APIResponseError(response, body["message"], code)
notion_client.errors.APIResponseError: API token is invalid.
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
