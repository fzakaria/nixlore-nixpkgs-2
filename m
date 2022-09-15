From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules/pyahocorasick: allow support for byte strings
Date: Thu, 15 Sep 2022 09:45:46 +0000
Message-ID: <191154.rc971773192@nixpkgs.nixlore.dev>
In-Reply-To: <191154.patch.8e0efbdfe91f@nixpkgs.nixlore.dev>
References: <191154@nixpkgs.nixlore.dev> <191154.patch.8e0efbdfe91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191154#discussion_r971773192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyahocorasick/default.nix b/pkgs/development/python-modules/pyahocorasick/default.nix
> @@ -20,6 +21,10 @@ buildPythonPackage rec {
>      hash = "sha256-APpL99kOwzIQjePvRDeJ0FDm1kjBi6083JMKuBqtaRk=";
>    };
>  
> +  preBuild = lib.optionalString (!buildAsUnicode) ''

```suggestion
  preBuild = ''
```
