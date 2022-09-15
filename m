From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules/pyahocorasick: allow support for byte strings
Date: Thu, 15 Sep 2022 09:45:37 +0000
Message-ID: <191154.rc971773050@nixpkgs.nixlore.dev>
In-Reply-To: <191154.patch.8e0efbdfe91f@nixpkgs.nixlore.dev>
References: <191154@nixpkgs.nixlore.dev> <191154.patch.8e0efbdfe91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191154#discussion_r971773050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyahocorasick/default.nix b/pkgs/development/python-modules/pyahocorasick/default.nix
> @@ -4,6 +4,7 @@
>  , fetchpatch
>  , pytestCheckHook
>  , pythonOlder
> +, buildAsUnicode ? true

```suggestion
```
That is mostly forbidden in pythonPackages due to pip not handling multiple variants of the same package.
