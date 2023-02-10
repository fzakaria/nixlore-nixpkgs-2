From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 6.8 -> 7.0.2
Date: Fri, 10 Feb 2023 11:21:12 +0000
Message-ID: <215654.c1425658735@nixpkgs.nixlore.dev>
In-Reply-To: <215654@nixpkgs.nixlore.dev>
References: <215654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215654#issuecomment-1425658735
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs

```nix
postPatch = ''
  patchShebangs tp/maintain
'';
```

Also please [rebase on staging](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).
