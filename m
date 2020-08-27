From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make pkgsStatic set "static" argument to true
Date: Thu, 27 Aug 2020 01:13:22 +0000
Message-ID: <96223.c681204478@nixpkgs.nixlore.dev>
In-Reply-To: <96223@nixpkgs.nixlore.dev>
References: <96223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96223#issuecomment-681204478
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's start with
```nix
{ stdenv, foo, bar
, static ? stdenv.targetPlatform.isStatic
}:
```
As @vcunat says as it's a nice small step that nevertheless solves the problem.
