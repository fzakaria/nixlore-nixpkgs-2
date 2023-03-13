From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.json-stream: 1.5.1 -> 2.1.1
Date: Mon, 13 Mar 2023 10:35:47 +0000
Message-ID: <210141.rc1133732491@nixpkgs.nixlore.dev>
In-Reply-To: <210141.patch.1dfdb568a9ef@nixpkgs.nixlore.dev>
References: <210141@nixpkgs.nixlore.dev> <210141.patch.1dfdb568a9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210141#discussion_r1133732491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-stream/default.nix b/pkgs/development/python-modules/json-stream/default.nix
> @@ -25,6 +26,7 @@ buildPythonPackage rec {

```suggestion

  buildInputs = [
    iconv
  ];

```
starts to fix the darwin build failure
