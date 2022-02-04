From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ng: disable broken "slow_write_pdf" tests
Date: Fri, 04 Feb 2022 21:20:45 +0000
Message-ID: <158118.rc799818049@nixpkgs.nixlore.dev>
In-Reply-To: <158118.patch.95f3334e3ebc@nixpkgs.nixlore.dev>
References: <158118@nixpkgs.nixlore.dev> <158118.patch.95f3334e3ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158118#discussion_r799818049
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -172,7 +172,8 @@ py.pkgs.pythonPackages.buildPythonApplication rec {
>    # - XDG_DATA_DIRS with test-specific fonts

```suggestion
  # - XDG_DATA_DIRS with test-specific fonts
  #
  # Skip test `slow_write_pdf` which fails on some systems:
  # https://github.com/NixOS/nixpkgs/issues/136626
```
