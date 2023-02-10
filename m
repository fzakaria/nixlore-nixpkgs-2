From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autocorrect: init at 2.6.2
Date: Fri, 10 Feb 2023 19:20:33 +0000
Message-ID: <215682.rc1103146288@nixpkgs.nixlore.dev>
In-Reply-To: <215682.patch.b881ca4548bb@nixpkgs.nixlore.dev>
References: <215682@nixpkgs.nixlore.dev> <215682.patch.b881ca4548bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215682#discussion_r1103146288
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/autocorrect/default.nix b/pkgs/tools/text/autocorrect/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, rustPlatform, fetchFromGitHub, Security }:

```suggestion
{ lib, stdenv, rustPlatform, fetchFromGitHub, Security }:
```
