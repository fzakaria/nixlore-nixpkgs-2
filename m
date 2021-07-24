From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: 4.4 -> 4.5
Date: Sat, 24 Jul 2021 11:18:02 +0000
Message-ID: <131309.c886038447@nixpkgs.nixlore.dev>
In-Reply-To: <131309@nixpkgs.nixlore.dev>
References: <131309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131309#issuecomment-886038447
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run `nixpkgs-review`, but it appears to be broken, both in `nixos-unstable` and current master (270afc54e1520caa0f34dc0e8b01362ed31f2688).

```
...
  File "/nix/store/rr88y95j876a6zg7gawz447i4py2sii4-nixpkgs-review-2.6.1/lib/python3.9/site-packages/nixpkgs_review/review.py", line 297, in parse_packages_xml
    values = (e.attrib["value"] for e in elem.getchildren())
AttributeError: 'xml.etree.ElementTree.Element' object has no attribute 'getchildren'
```
