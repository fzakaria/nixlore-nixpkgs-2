From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] SuperSlicer 2.4.58.5 and SuperSlicer 2.5.59.2
Date: Thu, 14 Sep 2023 12:21:55 +0000
Message-ID: <225817.rc1325866615@nixpkgs.nixlore.dev>
In-Reply-To: <225817.rc1251270863@nixpkgs.nixlore.dev>
References: <225817@nixpkgs.nixlore.dev> <225817.rc1251270863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225817#discussion_r1325866615
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -55,9 +57,8 @@ let
>      postInstall = null;

I removed the postInstall step again - prePatch (inherited from prusa-slicer) already contains some logic that should handle this case. Can you check if it works with the current state of the PR?
