From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydrus-api: init at 4.0.0
Date: Sun, 30 Oct 2022 08:00:28 +0000
Message-ID: <198187.r1161075640@nixpkgs.nixlore.dev>
In-Reply-To: <198187@nixpkgs.nixlore.dev>
References: <198187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198187#pullrequestreview-1161075640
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/198187#issuecomment-1296155969)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...[nix-shell:~/.cache/nixpkgs-review/pr-198187/results/python310Packages.hydrus-api/lib/python3.10/site-packages]$ python
Python 3.10.7 (main, Sep  5 2022, 13:12:31) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import hydrus_api            
>>> client = hydrus_api.Client()
>>> print(f"Client API version: v{client.VERSION}")
Client API version: v31
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
