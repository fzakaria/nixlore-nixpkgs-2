From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: init at 2020.10.111
Date: Sun, 06 Sep 2020 14:33:57 +0000
Message-ID: <97055.rc484077529@nixpkgs.nixlore.dev>
In-Reply-To: <97055.patch.6f2086a2fd14@nixpkgs.nixlore.dev>
References: <97055@nixpkgs.nixlore.dev> <97055.patch.6f2086a2fd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97055#discussion_r484077529
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, appimageTools, autoPatchelfHook, desktop-file-utils
> +  , fetchurl, runtimeShell }:

unused
```suggestion
  , fetchurl }:
```
