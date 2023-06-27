From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-graph: init at unstable-2023-01-01
Date: Tue, 27 Jun 2023 21:26:17 +0000
Message-ID: <239751.rc1244379043@nixpkgs.nixlore.dev>
In-Reply-To: <239751.patch.3fd348897f9f@nixpkgs.nixlore.dev>
References: <239751@nixpkgs.nixlore.dev> <239751.patch.3fd348897f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239751#discussion_r1244379043
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-graph/default.nix b/pkgs/applications/version-management/git-graph/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:

```suggestion
, stdenv
}:
```
