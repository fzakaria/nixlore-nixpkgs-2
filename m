From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] SuperSlicer 2.4.58.5 and SuperSlicer 2.5.59.2
Date: Sun, 10 Sep 2023 14:56:16 +0000
Message-ID: <225817.rc1320784661@nixpkgs.nixlore.dev>
In-Reply-To: <225817.rc1251270863@nixpkgs.nixlore.dev>
References: <225817@nixpkgs.nixlore.dev> <225817.rc1251270863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225817#discussion_r1320784661
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -55,9 +57,8 @@ let
>      postInstall = null;

Thanks, I've integrated this, but apparently OCCTWrapper.so is not always present in $out/bin? I've changed the command so it doesn't fail the build, but ideally we should figure out which configurations require this step.
