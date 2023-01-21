From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Sat, 21 Jan 2023 15:10:54 +0000
Message-ID: <211901.r1264631895@nixpkgs.nixlore.dev>
In-Reply-To: <211901@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#pullrequestreview-1264631895
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all these fixes @fabaff!! I noticed that cmake-language-server is giving back the wrong version now though: 

```
> cmake-language-server --version
cmake-language-server 0.0.0
```

~I can take a look at this though!~ - EDIT: I found out we can just set this for now:

```nix
  PDM_PEP517_SCM_VERSION = "2013.1";
```
