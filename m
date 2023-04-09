From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts.{blacklistExtensions, seekTo}: Init at unstable-2022-10-02
Date: Sun, 09 Apr 2023 16:31:47 +0000
Message-ID: <219349.rc1161310658@nixpkgs.nixlore.dev>
In-Reply-To: <219349.patch.589d611a40b9@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev> <219349.patch.589d611a40b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349#discussion_r1161310658
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/seek-to.nix b/pkgs/applications/video/mpv/scripts/seek-to.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:

```suggestion
{ lib
, stdenvNoCC
, fetchFromGitHub
}:
```
