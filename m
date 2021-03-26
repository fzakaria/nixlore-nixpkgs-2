From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.elementpath: 2.2.0 -> 2.2.1
Date: Fri, 26 Mar 2021 10:51:37 +0000
Message-ID: <117673.r622000348@nixpkgs.nixlore.dev>
In-Reply-To: <117673@nixpkgs.nixlore.dev>
References: <117673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117673#pullrequestreview-622000348
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117673#issuecomment-808114173)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-117673/results/python38Packages.elementpath/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import elementpath
>>> from xml.etree import ElementTree
>>> root = ElementTree.XML('<A><B1/><B2><C1/><C2/><C3/></B2></A>')
>>> elementpath.select(root, '/A/B2/*')
[<Element 'C1' at 0x7fd761699770>, <Element 'C2' at 0x7fd7616997c0>, <Element 'C3' at 0x7fd761699810>]
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
