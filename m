From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.simple-mpv-webui: init at 1.0.0
Date: Fri, 05 Jun 2020 15:36:45 +0000
Message-ID: <89262.rc436002502@nixpkgs.nixlore.dev>
In-Reply-To: <89262.patch.5930a0ea4495@nixpkgs.nixlore.dev>
References: <89262@nixpkgs.nixlore.dev> <89262.patch.5930a0ea4495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89262#discussion_r436002502
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix b/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub }:

Personal preference that makes future diffs easier to review & read:

```suggestion
{ stdenv
, fetchFromGitHun
}:
```
