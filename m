From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 12:42:54 +0000
Message-ID: <110473.rc562605563@nixpkgs.nixlore.dev>
In-Reply-To: <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r562605563
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
> @@ -0,0 +1,62 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule
> +, go-md2man
> +, podman

```suggestion
```
And remove podman from `buildInputs`. Context: 0c70afa6d1626c9a958cf09a9d27ee39217bc51c
