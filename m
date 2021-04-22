From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.httplib2: allow local networking on darwin
Date: Thu, 22 Apr 2021 23:18:54 +0000
Message-ID: <120201.r642767300@nixpkgs.nixlore.dev>
In-Reply-To: <120201@nixpkgs.nixlore.dev>
References: <120201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120201#pullrequestreview-642767300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and I get this warning from hammering:

```
warning: unused-argument
Unused argument: stdenv.
Near pkgs/development/python-modules/httplib2/default.nix:1:3:

────────────────────
  |
1 | { stdenv
  |   ^
────────────────────
```
