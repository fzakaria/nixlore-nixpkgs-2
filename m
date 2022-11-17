From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hickle: 4.0.4 -> 5.0.2; unbreak
Date: Thu, 17 Nov 2022 23:00:21 +0000
Message-ID: <189209.rc1025821603@nixpkgs.nixlore.dev>
In-Reply-To: <189209.rc1025138118@nixpkgs.nixlore.dev>
References: <189209@nixpkgs.nixlore.dev> <189209.rc1025138118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189209#discussion_r1025821603
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywick/default.nix b/pkgs/development/python-modules/pywick/default.nix
> @@ -1,16 +1,27 @@
>  { buildPythonPackage
>  , fetchFromGitHub
>  , pythonOlder
> -, pytest
> +, pytestCheckHook
> +, albumentations

@SuperSandro2000 in fact, despite ofborg being green on x64-linux,

```The following builds were skipped because they don't evaluate on x86_64-linux: python310Packages.pywick```

I knew that albumentations and prodict weren't in Nixpkgs and I'm sure I had `pywick` marked broken as per the first comment on this PR -- no idea how that didn't make it into `master` ?!
