From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinycss2, python3Packages.cssselect2: cleanup tests
Date: Tue, 07 Jul 2020 01:07:29 +0000
Message-ID: <92496.r443496177@nixpkgs.nixlore.dev>
In-Reply-To: <92496@nixpkgs.nixlore.dev>
References: <92496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92496#pullrequestreview-443496177
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have a slight preference to not worrying about code style (i.e. ``flake8, import sort``) when packaging python packages, but not enough to add/maintain specific patches like this. 

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds cleanly via ``nix-review``
* [x] Build has built-in tests, no extra tests run.

```
https://github.com/NixOS/nixpkgs/pull/92496
15 packages built:
python37Packages.cairosvg python37Packages.cssselect2 python37Packages.pygal python37Packages.qasm2image python37Packages.tinycss2 python37Packages.weasyprint python37Packages.xml2rfc python38Packages.cairosvg python38Packages.cssselect2 python38Packages.pygal python38Packages.qasm2image python38Packages.tinycss2 python38Packages.weasyprint xml2rfc sourcehut.metasrht
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
