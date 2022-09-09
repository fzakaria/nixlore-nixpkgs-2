From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdal python support
Date: Fri, 09 Sep 2022 07:46:29 +0000
Message-ID: <190444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190444
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am playing around with pdal, which thankfully is packaged for nixpkgs. But it seems to do some of the things I need to do, I should use the the [`python` filter](https://pdal.io/en/2.4.3/stages/filters.python.html#filters-python), or maybe even the [`PDAL` python package](https://github.com/PDAL/python), but when I try I get

```
PDAL: Couldn't create filter stage of type 'filters.python'.
You probably have a version of PDAL that didn't come with a plugin
you're trying to load.  Please see the FAQ at https://pdal.io/faq
```

I am a bit confused about the interplay between pdal, https://github.com/PDAL/python-plugins and https://github.com/PDAL/python, and how to build them locally. So ideally, I can just get it all from nixpkgs and don’t have to worry about it – hence this request for packaging help :-)


Pinging @nh2 and @erictapen because they have touched pdal before.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190444
