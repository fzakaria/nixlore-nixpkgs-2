From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-key-confirmer: init at 0.1
Date: Mon, 27 Sep 2021 17:02:24 +0000
Message-ID: <139228.rc716881991@nixpkgs.nixlore.dev>
In-Reply-To: <139228.patch.c48c82533b47@nixpkgs.nixlore.dev>
References: <139228@nixpkgs.nixlore.dev> <139228.patch.c48c82533b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139228#discussion_r716881991
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssh-key-confirmer/default.nix b/pkgs/tools/networking/ssh-key-confirmer/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  name = "ssh-key-confirmer";

```suggestion
  pname = "ssh-key-confirmer";
```
