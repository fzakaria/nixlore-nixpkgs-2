From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: init at 0.9.2
Date: Fri, 29 Apr 2022 02:05:28 +0000
Message-ID: <170566.rc861420680@nixpkgs.nixlore.dev>
In-Reply-To: <170566.patch.c25b74970d2b@nixpkgs.nixlore.dev>
References: <170566@nixpkgs.nixlore.dev> <170566.patch.c25b74970d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170566#discussion_r861420680
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/runitor/default.nix b/pkgs/tools/system/runitor/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, buildGoModule, fetchFromGitHub, testers, runitor }:

You shouldn't need to use `testers` here as `testVersion` is already exposed, I think:
```suggestion
{ lib, buildGoModule, fetchFromGitHub, testVersion, runitor }:
```

Also, could you squash the commits?
