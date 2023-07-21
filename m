From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Fri, 21 Jul 2023 12:27:05 +0000
Message-ID: <237915.rc1270620281@nixpkgs.nixlore.dev>
In-Reply-To: <237915.patch.a04b5cf56e0f@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev> <237915.patch.a04b5cf56e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#discussion_r1270620281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -1,62 +1,74 @@
> [...]
>      description = "A declarative statistical visualization library for Python.";
> -    homepage = "https://github.com/altair-viz/altair";
> +    homepage = "https://altair-viz.github.io";
> +    downloadPage = "https://github.com/altair-viz/altair";
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ teh ];
> +    maintainers = with maintainers; [ teh vinetos ];
>      platforms = platforms.unix;

```suggestion
```
I only just noticed: that is the default for buildPythonPackage and should not be repeated
