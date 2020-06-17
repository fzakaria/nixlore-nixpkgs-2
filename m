From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: issue collection/overview of wxWidgets, wxGTK, wxPython (Phoenix), wxmac
Date: Wed, 17 Jun 2020 03:19:13 +0000
Message-ID: <90654.c645122758@nixpkgs.nixlore.dev>
In-Reply-To: <90654@nixpkgs.nixlore.dev>
References: <90654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90654#issuecomment-645122758
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4. `wxPython`, `wxPython30`, `wxPython_4_0`
>    What attribute should `wxPython-4.1.0` be?
>    @veprbl seemingly suggested the `_4_0` [here](https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299567157)

This is based on a proposal: https://discourse.nixos.org/t/an-attrpath-format-policy-proposal/235
It was not formally accepted, I believe. And there are some namespaces where it is not always followed (e.g. for `pythonPackages` the attribute name supposed to match pypi package name)
